codeunit 50022 "Asset Guided Experience"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Guided Experience", 'OnRegisterAssistedSetup', '', false, false)]
    local procedure RegisterAssistedSetup()
    var
        GuidedExperience: Codeunit "Guided Experience";
        AssistedSetupGroup: Enum "Assisted Setup Group";
        VideoCategory: Enum "Video Category";
    begin
        GuidedExperience.InsertAssistedSetup(
            'Set up Asset Tracking',
            'Asset Tracking',
            'Set up number series, alerts and optional sample data for employee asset tracking.',
            5,
            ObjectType::Page,
            Page::"Asset Setup Wizard",
            AssistedSetupGroup::GettingStarted,
            '',
            VideoCategory::Uncategorized,
            '');
    end;
}