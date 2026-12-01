L_TITLE='Users & Groups'
L_OBJ='2.2'
L_TICKET='PP-111'
L_FROM='Priya Shah, HR'
L_SUBJECT='New hires start Monday, plus one offboarding'
L_BODY='Hi! We have new people starting: Ana in sales, and Ben and Carla in support. Dev is a contractor who needs a short-term account. The list is in ~/linuxlab2/newhires.csv. Please set up their accounts with the right groups and our password rules. Then we have a few lockouts and an offboarding. Thank you!'
L_CLOSE='Onboarding and offboarding done. Priya'\''s spreadsheet matches the server.'
L_STEPS=16
L_STUCK='• useradd: user '\''areyes'\'' already exists: You ran it before. Skip ahead, or run the cleanup step and start over.
• useradd: group '\''sales'\'' does not exist: Do the groupadd step first.
• Permission denied on /home/<user>: Other users'\'' homes are private. Use sudo ls.
• sudo su - cdiaz logs you in: The shell change didn'\''t apply. Check: getent passwd cdiaz'
