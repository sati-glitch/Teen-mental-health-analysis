// Power Query M-Script for Social Media & Health Dataset Transformation
let
    // Step 1: Source Data Extraction
    Source = Csv.Document(File.Contents("C:\Data\Teen_Social_Media_Health.csv"), [Delimiter=",", Encoding=65001]),
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),

    // Step 2: Datatype Assignment
    ChangeTypes = Table.TransformColumnTypes(PromoteHeaders, {
        {"Student_ID", Int64.Type},
        {"Age", Int64.Type},
        {"Gender", type text},
        {"Platform_Usage", type text},
        {"Social_Media_Usage_Hours", type number},
        {"Sleep_Hours", type number},
        {"Physical_Activity_Hours", type number},
        {"GPA", type number},
        {"Stress_Level", Int64.Type},
        {"Addiction_Level", Int64.Type}
    }),

    // Step 3: Conditional Age Group Categorization
    AddAgeGroup = Table.AddColumn(ChangeTypes, "Age Group", each 
        if [Age] >= 13 and [Age] <= 15 then "13-15" 
        else if [Age] >= 16 and [Age] <= 18 then "16-18" 
        else "19-21", type text),

    // Step 4: Clean Text Formatting
    TrimGender = Table.TransformColumns(AddAgeGroup, {{"Gender", Text.Trim, type text}}),
    TrimPlatform = Table.TransformColumns(TrimGender, {{"Platform_Usage", Text.Trim, type text}})
in
    TrimPlatform
