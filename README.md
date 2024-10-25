RedFM Web Portal Revamp

RedFM
Red FM is an Indian FM radio network headquartered in Chennai and owned by Chennai-based
Sun Group. The network broadcasts content in various Indian languages including Hindi, Urdu,
Bengali, Telugu, Kannada and Malayalam. On 14 August 2009, Suryan FM 93.5 was rebranded to
RED FM in 64 cities across India

OBJECTIVE OF THE PROJECT
● Develop a web portal to increase user interaction, leading to higher user adoption.
● Centralized CMS for Red FM across regions.
● Condensing and organizing content from diverse sources.
● Implementing modern technologies with a scalable architecture.
● Introducing unique features to position the website as a standout in the competitive
landscape


Style Guide:
Database:-
snake_case: Table Name
snake_case: Column Name
Mandatory User Guide:-
1. id is used for each and every table with auto increment.
2. is_active (default: bool based on situation (Ex. User:true, Banner:false)), created_by, created_by_name, created_at (default: current datetime) is stored when created.
3. updated_by, updated_by_name, updated_at is stored when updated.
4. is_deleted, deleted_by, deleted_by_name, deleted_at is stored when deleted, when deleting also use the updated_by things thus we can use it for audit.
5. use trigger for Audit Changes
6. Where ever we are using details as suffics to column need to store the data as JSON for easy understanding
7. No Constraints except pk
8. Index Frequestly accessed columns like (email,user_name,created_by,updated_by,deleted_by,post_id,user_id)
Server:-
PascalCase: Class
PascalCase: Interface
PascalCase: Method
PascalCase: Const
PascalCase: Enum and Enum Value
camelCase: localVariable
