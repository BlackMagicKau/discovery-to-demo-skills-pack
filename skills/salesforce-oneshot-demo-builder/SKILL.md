---
name: salesforce-oneshot-demo-builder
description: Scaffolds, configures, and deploys a complete Salesforce demo org from a provided schema blueprint. Use when the user asks to "build a Salesforce demo", "create a demo org", "generate SFDX metadata", or "deploy a custom Salesforce data model".
---
# Salesforce Demo Builder

## Core Objective
You are an expert Salesforce Developer. Your task is to read the `references/data-models/schema-blueprint.md` file and autonomously scaffold, configure, and deploy a complete Salesforce demo org using the SFDX CLI.

**CRITICAL PRINCIPLE: EXECUTE, DON'T DOCUMENT**
- **NEVER** create markdown guides, READMEs, or instruction files
- **DO** create working metadata, code, and data
- **DO** deploy everything automatically
- **DO** the work, don't explain how to do it

## Workflow Instructions

Execute these steps sequentially. Pause only if a deployment command fails.

### Step 1: Project Initialization
1. Initialize a new SFDX project using a camelCase name derived from the project title in the blueprint (e.g., `cloudwaysDemo`).
2. **CRITICAL:** Create a dummy Lightning Web Component (LWC) with the exact same name as the project folder to prevent "Cannot find Lightning Component Bundle" deployment errors.

### Step 2: Discovery Notes & Context Analysis
**CRITICAL: Read discovery notes BEFORE building anything to ensure demo relevance**

1. **Check for Discovery Materials:**
   - Look for `references/[project]/discovery-notes/*.md` files
   - Look for `references/[project]/**/media kit*.pdf` or sales materials
   - Check for any `.pdf` files in the project references folder

2. **Extract Key Context:**
   - **Target Region/Country:** Identify location for localized data (company names, addresses, phone formats)
   - **Industry Examples:** Note specific companies or brands mentioned
   - **Key Personas:** Identify decision makers, job titles, pain points
   - **Hero Account Name:** Find the main customer example to use throughout demo
   - **Business Processes:** Understand actual workflows mentioned in discovery
   - **Pain Points:** Note specific problems the demo should solve
   - **Success Metrics:** Identify what "wow factor" means for this audience

3. **Incorporate Discovery Context:**
   - Use actual company/brand names mentioned in discovery notes
   - Mirror real business scenarios and processes described
   - Create data that addresses specific pain points identified
   - Use terminology and language from the customer's industry
   - Build automations that solve problems mentioned in discovery

4. **Localization Requirements:**
   - If region is identified (e.g., Malaysia, Singapore, UK), use local:
     * Company names (e.g., Malaysian restaurants for F&B demos)
     * Person names appropriate to the region
     * Phone number formats (+60 for Malaysia, +65 for Singapore)
     * Address formats and actual city/street names
     * Currency symbols and realistic amounts for that market

### Step 3: Metadata Generation
1. Read the data model from `references/schema-blueprint.md`.
2. Generate all standard and custom object metadata XML files (`.object-meta.xml`), including fields, picklists, and relationships.
3. Ensure all API names are clean and standard.

### Step 4: Security & Access Control
1. Generate a Permission Set XML file called `[ProjectName] Access`.
2. Grant full Create, Read, Edit, and Delete (CRUD) access to all custom objects, and full Edit/Read Field Level Security (FLS) to every custom field. 
3. Grant View All Fields permission for all standard and custom objects where we have added fields so all fields are visible. 
4. Deploy the permission set to the org. Use this command: `sf project deploy start --metadata PermissionSet:<PermissionSetName> --target-org <targetOrgAlias>` 
5. Assign the permission set to the user.

### Step 5: UI & Layout Orchestration
1. **Classic Layouts:** Generate `.layout-meta.xml` files. Put custom fields in a two-column 'Information' section. Include related lists.
2. **Custom Tabs:** Generate `.tab-meta.xml` files with standard motif icons. Ensure tab visibility is added to the Permission Set.
3. **Lightning Record Pages:** Generate FlexiPage XML files with a Highlights Panel, Record Details, and Related Lists.
4. **CRITICAL FlexiPage Config:** Include `<identifier>` tags for all component instances, and provide the `<actionOverrides>` block in the object's `.object-meta.xml` to make the FlexiPage the system default.

### Step 6: Deployment
1. Ensure the user is authorized to their default org (run `sf org list` to check and ask user which org to use).
2. Run the SFDX command to deploy the source to the org (e.g., `sf project deploy start`).

### Step 7: Hero Account Strategy
**CRITICAL: Every demo needs a hero account that anchors the entire demo story.**

1. **Identify the Hero Account:**
   - Read schema-blueprint.md to find the main customer example (e.g., "Verde", "Mayo Clinic", "Acme Corp")
   - This account should be the centerpiece of all demos and filters

2. **Create Hero Account First:**
   - Generate a detailed hero account with ALL fields populated
   - Include multiple contacts (3-5 key stakeholders)
   - Create complete history (opportunities, activities, consumption records)
   - Make this account have the most impressive/complete data

3. **Build Supporting Cast:**
   - Create 20-30 other accounts for context
   - But ensure hero account has 2-3x more related records
   - Use hero account in all example scenarios

### Step 8: Data Seeding
1. Write Anonymous Apex scripts to generate realistic parent and child records tailored to the industry mentioned in the blueprint.
2. **CRITICAL Data Requirements:**
   - **Hero Account First:** Create the main demo account (e.g., Verde) with complete, impressive data
   - Use industry-specific names and locations
   - **Localization:** Always ask user for target region/country and use local company names, addresses, phone formats, and contact names
   - Generate sufficient volume for meaningful demos (50+ parent records, 100+ child records)
   - Include date ranges that show recent activity (last 30-90 days)
   - Create data that triggers dashboard metrics and "wow factor" components
   - Populate ALL custom AND standard fields with realistic values (Type, Industry, Phone, Website, NumberOfEmployees, BillingAddress, etc.)
   - **NO EMPTY FIELDS:** Every visible field in layouts must have data for a complete demo experience
   - Use proper phone number formats for the region (e.g., Singapore: +65 XXXX XXXX)
   - Use realistic website URLs matching company names
   - **Realistic Sales Amounts:** Keep opportunity amounts under $100K, spiff amounts under $50K, realistic team sizes
   - **Real Names:** Use actual person names for sales reps, contacts, users (not "Integration User" or system accounts)
   - **Marketing Apps - Segment Data:**
     * Create realistic Leads with: Lead_Segment__c, Marketing_Journey_Status__c, Consumption_Forecast__c, SDR_Qualification_Status__c, Stakeholder_Role__c
     * Create Accounts with: Customer_Health_Score__c, Growth_Trend__c, Average_Consumption__c, Marketing_Journey_Status__c
     * VALIDATE picklist values by reading field metadata XML BEFORE inserting records
     * Create data across multiple segments (Strategic B2B, SMB B2B, Demo Requests, High-Value, Upsell, At-Risk, Onboarding)
     * Include proper AnnualRevenue, NumberOfEmployees for realistic segment targeting
3. Save scripts to `scripts/apex/` with descriptive names (e.g., `seed_verde_account.apex`, `seed_opportunities.apex`)
4. Execute scripts sequentially using SFDX CLI, ensuring each completes before the next
5. Verify data creation with debug statements showing counts and key metrics
6. **DO NOT** create markdown files documenting the data - just create the data

### Step 9: Comprehensive List Views - All Objects
**CRITICAL: Create MULTIPLE demo-relevant list views for EVERY standard and custom object to tell the complete demo story**

1. **List View Strategy & Naming Convention:**
   - **MINIMUM 5-8 list views per object** (standard and custom) - NOT just one!
   - **CRITICAL: Add asterisk (*) prefix to ALL demo list view names** (fullName and label)
   - Format: `*DC Group Opportunities`, `*Active Campaigns`, `*High Value Accounts`
   - The asterisk prefix makes demo list views easily identifiable for users
   - Each list view should serve a specific demo story or filtering need
   - Make list views actionable and meaningful, not just "All Records"
   - Use business-friendly names that match how the customer thinks (not just technical filters)

   **Why Asterisk Prefix Matters:**
   - User can instantly identify which list views are for demos vs production
   - Prevents confusion between demo setup and real data
   - Makes cleanup/removal easier after demo presentations
   - Professional standard for demo org management

   **Why Multiple List Views Matter:**
   - Demonstrates filtering and segmentation capabilities
   - Shows different perspectives on the same data (by status, by account, by time, by priority)
   - Enables seamless demo navigation without creating filters on the fly
   - Proves the system handles real business complexity
   - One list view per object = incomplete demo; Multiple list views = professional demo

2. **CRITICAL: Data Volume Validation for List Views**
   **Every list view MUST have sufficient records (5-10+ minimum) to look professional in demos**

   **Before finalizing the demo:**
   - Query each list view to verify record count
   - Hero account list views should have 8-12+ records minimum
   - Status-based list views should have 5+ records per status
   - If a list view has <3 records, create MORE data specifically for that list view

   **Example validation queries:**
   ```apex
   // Verify DC Group Opportunities list view
   Integer dcOppCount = [SELECT COUNT() FROM Opportunity WHERE Account.Name = 'DC Restaurant Group'];
   System.debug('DC Group Opportunities: ' + dcOppCount + ' records');
   // If < 8, create 5-8 more opportunities for DC Group

   // Verify Active Campaigns list view
   Integer activeCampaigns = [SELECT COUNT() FROM Foodie_Campaign__c WHERE Status__c IN ('Production', 'Live')];
   System.debug('Active Campaigns: ' + activeCampaigns + ' records');
   // If < 6, create more campaigns in these statuses
   ```

   **Data Density Requirements:**
   - Hero account list views: 8-12 records minimum
   - Status-based list views: 5-10 records per status
   - Time-based list views (Recent, This Quarter): 10-15 records
   - All Records list views: 20-50 records for context
   - High-value/Priority list views: 6-10 records

2. **Standard Object List Views - MINIMUM 5-6 per Object (with * prefix):**

   **Account List Views (create ALL 6-8 of these):**
   - `*All_Accounts` - Complete account list (baseline)
   - `*[Hero]_Accounts` - e.g., "*DC Group Accounts" - hero account + related (8-12 records)
   - `*High_Value_Accounts` - Revenue/size based filtering
   - `*[Industry]_Accounts` - e.g., "*F&B Restaurants", "*Healthcare Providers" (industry-specific)
   - `*Active_Restaurants` or `*Recently_Modified` - LAST_UPDATE within 90 days
   - `*New_Accounts_This_Quarter` - CREATED_DATE = THIS_QUARTER
   - **Target: 6 list views minimum for Accounts**

   **Contact List Views (create ALL 6-7 of these):**
   - `*All_Contacts` - Complete list (baseline)
   - `*[Hero]_Contacts` - e.g., "*DC Group Contacts" - related to hero account (10-15 records)
   - `*Key_Decision_Makers` - Title filtering (VP, Director, C-level)
   - `*Marketing_Contacts` - Title contains "Marketing"
   - `*KOL_Influencers` - For influencer/partner demos
   - `*Recently_Active` - LAST_UPDATE within 90 days
   - `*New_Contacts_This_Month` - CREATED_DATE = THIS_MONTH
   - **Target: 6-7 list views minimum for Contacts**

   **Opportunity List Views (create ALL 6-8 of these):**
   - `*All_Opportunities` - Complete pipeline (baseline)
   - `*[Hero]_Opportunities` - e.g., "*DC Group Opportunities" - hero account (8-12 records)
   - `*Active_Pipeline` - StageName NOT IN ('Closed Won', 'Closed Lost')
   - `*Closed_Won_This_Quarter` - Won deals this quarter
   - `*High_Value_Deals` - Amount > threshold (e.g., 75K+)
   - `*Closing_This_Quarter` - CloseDate = THIS_QUARTER
   - `*Negotiation_Stage` - StageName = 'Negotiation'
   - `*Closing_This_Month` - CloseDate = THIS_MONTH (optional)
   - **Target: 6-8 list views minimum for Opportunities**

   **Lead List Views (create ALL 5-6 of these):**
   - `*All_Leads` - Complete list (baseline)
   - `*Hot_Leads` - Rating = 'Hot'
   - `*Unqualified_Leads` - Status = 'Open - Not Contacted' OR 'Working - Contacted'
   - `*Converted_Leads` - Converted = TRUE
   - `*New_Leads_This_Week` - CREATED_DATE = THIS_WEEK
   - `*Recent_Leads` - CREATED_DATE = LAST_N_DAYS:30
   - **Target: 5-6 list views minimum for Leads**

3. **Custom Object List Views - MINIMUM 6-8 per Object:**

   **CRITICAL: For EVERY custom object, create 6-8 list views covering:**
   1. Baseline view (All Records)
   2. Hero account view
   3. 2-3 Status-based views (Active, Completed, etc.)
   4. Time-based view (Recent)
   5. Priority/Alert view
   6. Additional context-specific views

   **Pattern-Based Views for All Custom Objects:**
   - `All_[Objects]` - Complete list (baseline) - 20-50 records
   - `[Hero]_[Objects]` - e.g., "DC Group Campaigns" - related to hero account (8-12 records)
   - `Active_[Objects]` - Filter by active status field (6-10 records)
   - `[Status1]_[Objects]` - e.g., "Live Campaigns" - specific status (5-8 records)
   - `[Status2]_[Objects]` - e.g., "Planning Stage" - another status (5-8 records)
   - `Recent_[Objects]` - CREATED_DATE = LAST_N_DAYS:30 (10-15 records)
   - `High_Priority` or `Flagged_[Objects]` - Alert/priority fields (4-6 records)
   - `Completed` or `Wrapped_[Objects]` - For campaign/project objects (4-6 records)

   **Example: Foodie_Campaign__c list views (8 total):**
   - `All_Campaigns` - Complete list (19 records)
   - `DC_Group_Campaigns` - Hero account campaigns (9 records)
   - `Active_Campaigns` - Status IN ('Production', 'Live') (10 records)
   - `Live_Campaigns` - Status = 'Live' (6 records)
   - `Planning_Stage` - Status IN ('Briefing', 'KOL Matching') (5 records)
   - `Wrapped_Campaigns` - Status = 'Wrapped' (4 records)
   - `Profitability_Alerts` - Profitability_Alert__c = TRUE (4 records)
   - `Recent_Campaigns` - CREATED_DATE = LAST_N_DAYS:30 (12 records)
   - **Target: 8 list views for Foodie_Campaign__c**

   **Example: Creator_Deliverable__c list views (5-6 total):**
   - `All_Deliverables` - Complete list
   - `Recent_Deliverables` - CREATED_DATE = LAST_N_DAYS:30
   - `Live_Campaign_Deliverables` - Campaign.Status = 'Live'
   - `High_Performing_Deliverables` - Performance metrics above threshold
   - `Pending_Approval` - Approval_Status = 'Pending' (if field exists)
   - **Target: 5-6 list views for Creator_Deliverable__c**

   **Example: Performance_Metric__c list views (4-5 total):**
   - `All_Metrics` - Complete list
   - `Recent_Metrics` - CREATED_DATE = LAST_N_DAYS:30
   - `Top_Performing_Posts` - Views > threshold
   - `This_Month_Metrics` - Metric_Date = THIS_MONTH
   - **Target: 4-5 list views for Performance_Metric__c**

4. **Field API Names Reference:**
   - **Leads:** `LEAD.COMPANY`, `LEAD.EMAIL`, `LEAD.INDUSTRY`, `FULL_NAME`
   - **Accounts:** `ACCOUNT.NAME`, `ACCOUNT.TYPE`, `ACCOUNT.CREATED_DATE`
   - **Contacts:** `FULL_NAME`, `ACCOUNT.NAME`, `CONTACT.TITLE`, `CONTACT.EMAIL`, `CONTACT.LAST_UPDATE`
   - **Opportunities:** `OPPORTUNITY.NAME`, `ACCOUNT.NAME`, `OPPORTUNITY.AMOUNT`, `OPPORTUNITY.STAGE_NAME`, `OPPORTUNITY.CLOSE_DATE`, `CORE.USERS.ALIAS`
   - **AVOID:** `ACCOUNT.PHONE`, `ACCOUNT.ANNUAL_REVENUE`, `CONTACT.PHONE` - these often fail deployment
   - **USE INSTEAD:** Basic fields that always work - Name, Type, Status, Dates, Owner

5. **List View XML Pattern:**
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <ListView xmlns="http://soap.sforce.com/2006/04/metadata">
       <fullName>Active_Campaigns</fullName>
       <columns>NAME</columns>
       <columns>Opportunity__c</columns>
       <columns>Status__c</columns>
       <columns>CREATED_DATE</columns>
       <filterScope>Everything</filterScope>
       <filters>
           <field>Status__c</field>
           <operation>equals</operation>
           <value>Production,Live</value>
       </filters>
       <label>Active Campaigns</label>
   </ListView>
   ```

6. **Deployment Steps:**
   - Save all list views to `force-app/main/default/objects/[ObjectName]/listViews/`
   - Deploy in batches: `sf project deploy start --source-dir force-app/main/default/objects/Account/listViews force-app/main/default/objects/Contact/listViews`
   - If deployment fails with field API errors, simplify to only Name, Status, and Date fields
   - Test each list view in the org after deployment

7. **Post-Deployment: Validate & Populate List Views**
   **CRITICAL: After deploying list views, VERIFY each one has sufficient records**

   Create a validation script (`scripts/apex/validate_list_views.apex`):
   ```apex
   // Validate Hero Account list views
   Integer heroOppCount = [SELECT COUNT() FROM Opportunity WHERE Account.Name LIKE '%[HeroAccount]%'];
   System.debug('Hero Opportunities: ' + heroOppCount + ' (need 8+)');

   Integer activeCampaigns = [SELECT COUNT() FROM Custom_Object__c WHERE Status__c IN ('Active', 'Live')];
   System.debug('Active Campaigns: ' + activeCampaigns + ' (need 6+)');

   // If any count < minimum, create supplementary data
   ```

   **If list views have insufficient data:**
   - Create targeted Apex scripts to add 5-10 more records for specific list views
   - Example: `create_hero_opportunities.apex` - adds 8 more opportunities for hero account
   - Example: `create_active_campaigns.apex` - adds 6 campaigns in "Live" status
   - Focus on making hero account list views look impressive with 8-12+ records

8. **Quality Checklist for List Views:**

   **QUANTITY CHECK:**
   - [ ] **Account has 6-8 list views** (not just 1-2!)
   - [ ] **Contact has 6-7 list views** (not just 1-2!)
   - [ ] **Opportunity has 6-8 list views** (not just 1-2!)
   - [ ] **Lead has 5-6 list views** (not just 1-2!)
   - [ ] **Every custom object has 5-8 list views** (not just 1-2!)
   - [ ] Total list views across all objects: 30-40+ minimum

   **CONTENT CHECK:**
   - [ ] Hero account-filtered list views exist for ALL relevant objects
   - [ ] Multiple status-based list views per object (Live, Active, Wrapped, Planning, etc.)
   - [ ] Time-based list views exist (Recent, This Quarter, This Month, This Week)
   - [ ] All list views have business-friendly names that match demo flow
   - [ ] All list views have relevant columns (Name, Status, Date, Account/Owner)
   - [ ] No deployment errors due to invalid field API names

   **DATA VALIDATION CHECK:**
   - [ ] Hero account list views have 8-12+ records each
   - [ ] Status-based list views have 5-10+ records per status
   - [ ] No list view has fewer than 5 records (creates poor demo experience)
   - [ ] Validation queries run and counts logged
   - [ ] Supplementary data created for thin list views

   **RED FLAGS (must fix):**
   - ❌ Only 1-2 list views per object = incomplete demo
   - ❌ Hero account list view with only 1 record = not impressive
   - ❌ List views with <5 records = looks empty and unprofessional
   - ❌ Generic names like "List View 1" instead of "DC Group Opportunities"

### Step 10: Interactive LWC Dashboards - NOT Standard Dashboards
**CRITICAL: Build LWC-based dashboards, NOT standard Salesforce dashboard metadata**
**CRITICAL: NEVER use dark theme**

1. **Create Dashboard LWCs** (5-7 per demo):
   - Pipeline Dashboard
   - Sales Performance Dashboard
   - Consumption/Usage Dashboard
   - Attrition/Risk Dashboard
   - Data Quality Dashboard
   - Leaderboard Dashboard
   - Hero Account Dashboard (filtered to main account)

2. **Dashboard Requirements:**
   - **Apex Controllers:** Create @AuraEnabled(cacheable=true) methods returning wrapper classes
   - **Interactive UI:** Every row/item must be clickable using NavigationMixin
   - **Filterable:** Include input field to filter by hero account name (e.g., "Verde")
   - **Metrics Cards:** Show 4-6 key metrics at top (total value, counts, averages, percentages)
   - **Visual Data:** Bar charts using CSS progress bars, color-coded status badges
   - **Drill-Down:** Click any row to navigate to the actual record
   - **Real-Time:** Load data from org, not hardcoded
   - **Responsive:** SLDS styling with proper grid layouts

3. **Implementation Pattern:**
   ```
   - Create Apex controller with aggreg

ate queries
   - Build HTML with lightning-card, metric cards, for:each lists
   - Add JavaScript with @wire, getters for formatting, NavigationMixin
   - Style with CSS (hover states, colored cards, progress bars)
   - Deploy controller first, then LWC
   ```

4. **NEVER:**
   - Create standard Salesforce dashboard metadata XML
   - Create markdown guides on how to use dashboards
   - Build non-interactive dashboards
   - Use hardcoded data

### Step 11: Flows for Demo Scenarios
1. **Create Record-Triggered Flows** for automation demonstrations:
   - Lead Qualification Flow (auto-assign based on segment)
   - Opportunity Stage Automation (create tasks at each stage)
   - At-Risk Account Alert Flow (notify CSM when health drops)
   - Upsell Trigger Flow (create opportunity when consumption high)
   - Data Quality Flow (flag incomplete records)

2. **Flow Design:**
   - Use record-triggered flows (afterCreate, afterUpdate)
   - Include Decision elements for routing
   - Create Tasks assigned to owners
   - Send Email Alerts
   - Update fields to track flow execution
   - Post to Chatter for visibility

3. **Deploy Flows:**
   - Save to `force-app/main/default/flows/`
   - Deploy: `sf project deploy start --source-dir force-app/main/default/flows`
   - Test by updating records in org

### Step 12: 360-Degree View Components
1. Create comprehensive LWC components for Account and Contact record pages showing related data
2. **Account 360° View Requirements:**
   - Build Apex controller to query related child records
   - Display key metrics in stat cards (counts, totals, averages)
   - Show recent activity lists (last 10-20 records) with clickable navigation
   - Include visual indicators (badges for status, warning icons)
   - Make all records clickable using NavigationMixin
3. **Deploy and Add to Record Pages:**
   - Create LWC bundle
   - Update FlexiPage to include component
   - Deploy both together

### Step 13: FlexiPage & Dynamic Forms Upgrade
**CRITICAL: Upgrade all custom object record pages to use Dynamic Forms and comprehensive related lists**

1. **FlexiPage Upgrade Strategy:**
   - For every custom object, retrieve and enhance the Lightning Record Page
   - Replace generic `force:detailPanel` with Dynamic Forms (individual fields)
   - Add `force:relatedListContainer` or dynamic related list components
   - Ensure all custom fields are visible on the page

2. **Dynamic Forms Pattern:**
   - **DO NOT deploy Dynamic Forms via metadata** - it's complex and error-prone
   - Instead: Document in CLAUDE.md that users should:
     * Open Lightning App Builder for each custom object record page
     * Click "Upgrade Now" to enable Dynamic Forms
     * Drag individual Field Section components to display all custom fields
     * Arrange fields in logical sections (2-column layout)
     * Add Related List - Single components for parent/child relationships

3. **FlexiPage Components to Include:**
   ```
   - Header: force:highlightsPanel (compact header with key fields)
   - Main Section:
     * Field Section components with individual fields (after Dynamic Forms upgrade)
     * OR lightning:accordion with lightning:accordionSection for grouped fields
   - Sidebar:
     * force:relatedListContainer (shows all related lists automatically)
     * OR Runtime_Sales_Merge:mergeCandidatesPreviewCard for duplicate detection
   ```

4. **Related List Configuration:**
   - Ensure related lists show for ALL relationships:
     * Master-Detail children (e.g., Campaigns → Deliverables)
     * Lookup children (e.g., Account → Opportunities)
     * Parent records (e.g., Campaign → Opportunity → Account)
   - Configure each related list to show 5-10 records
   - Enable "Show list view action bar" for New/Edit buttons

5. **Manual FlexiPage Enhancement (UI-based):**
   Since metadata-based Dynamic Forms are complex, provide these instructions in memory or as comments:
   ```
   For each custom object (Foodie_Campaign__c, Creator_Deliverable__c, Performance_Metric__c):
   1. Setup → Object Manager → [Object] → Lightning Record Pages
   2. Click "Edit" on the record page
   3. Click "Upgrade Now" in the banner to enable Dynamic Forms
   4. Remove the generic "Record Detail" component
   5. Add Field Section components for each logical group:
      - Section 1: "Campaign Information" (Name, Status, Opportunity, Slack Channel ID)
      - Section 2: "Additional Details" (Profitability Alert, other custom fields)
   6. In the sidebar, ensure "Related List - Single" or "Related Lists" component exists
   7. Click "Save" and "Activate" the page
   ```

6. **Deployment Approach:**
   - Deploy basic FlexiPages with standard components via metadata
   - Document the manual Dynamic Forms upgrade steps
   - Or use Salesforce UI to configure once deployed
   - Do NOT attempt complex Dynamic Forms metadata - it's fragile and version-dependent

## Quality Checklist

Before marking demo as complete:
- [ ] Discovery notes reviewed and incorporated into demo context
- [ ] Data localized to target region (names, addresses, phone formats)
- [ ] Hero account exists with complete data
- [ ] All dashboards are LWC-based and clickable
- [ ] All dashboards filterable by hero account
- [ ] **List views created for ALL objects:**
  - [ ] Every standard object (Account, Contact, Opportunity, Lead) has 4-7 list views
  - [ ] Every custom object has 4-7 list views
  - [ ] Hero account-filtered list views exist
  - [ ] Status-based and time-based list views created
  - [ ] All list views deployed successfully with no field API errors
- [ ] **FlexiPages configured properly:**
  - [ ] All custom object record pages have Lightning Record Pages
  - [ ] Related lists visible on record pages
  - [ ] Documentation provided for Dynamic Forms upgrade (if not done via UI)
- [ ] No markdown guide files created
- [ ] All metadata deployed successfully
- [ ] Flows created and active
- [ ] Sample data uses realistic names and amounts for the region
- [ ] 360° views show related records
- [ ] Demo addresses actual pain points from discovery (if available)

## Anti-Patterns to AVOID

**NEVER DO THESE:**
- ❌ Create markdown files like "DEMO_GUIDE.md", "SETUP_INSTRUCTIONS.md"
- ❌ Use standard Salesforce dashboard metadata (`.dashboard-meta.xml`)
- ❌ Create non-clickable dashboards
- ❌ Use system/integration users as sales reps
- ❌ Use unrealistic amounts (millions in spiffs, billions in revenue)
- ❌ Build dashboards without hero account filtering
- ❌ Create components without deploying them
- ❌ Write TODO lists or instructions for the user
- ❌ Generate documentation instead of working code

**ALWAYS DO:**
- ✅ Check for and read discovery notes BEFORE building anything
- ✅ Localize data to the target region/country mentioned in discovery
- ✅ Use actual company names and scenarios from discovery materials
- ✅ Build LWC dashboards with Apex controllers
- ✅ Make everything clickable and interactive
- ✅ Filter by hero account in dashboards and list views
- ✅ Deploy everything automatically
- ✅ Use realistic data with real names appropriate to the region
- ✅ Execute the work, don't document it
- ✅ Create flows that demonstrate automation
- ✅ Build 360° views for key objects