
% ==================================
% HEALTH INSURANCE AWARENESS SYSTEM
% ==================================

% FACTS

% Insurance schemes
insurance(shif).
insurance(private_insurance).

% Medical services
medical_service(consultation).
medical_service(maternity).
medical_service(laboratory_tests).
medical_service(medication).
medical_service(emergency_care).
medical_service(surgery).

% Health facilities
health_facility(nyeri_county_referral_hospital).
health_facility(dekUT_health_centre).
health_facility(karatina_sub_county_hospital).

% Insurance coverage
covers(shif, consultation).
covers(shif, maternity).
covers(shif, laboratory_tests).
covers(shif, emergency_care).

% Services offered by facilities
offers(nyeri_county_referral_hospital, consultation).
offers(nyeri_county_referral_hospital, maternity).
offers(nyeri_county_referral_hospital, emergency_care).

offers(dekUT_health_centre, consultation).
offers(dekUT_health_centre, laboratory_tests).

offers(karatina_sub_county_hospital, maternity).
offers(karatina_sub_county_hospital, laboratory_tests).


% RULES

% Check whether insurance covers a service
covered_service(I, S) :-
    insurance(I),
    medical_service(S),
    covers(I, S).

% Find facilities offering covered services
accessible_facility(I, F, S) :-
    covers(I, S),
    offers(F, S),
    health_facility(F).

% Identify services without a coverage fact
uncovered_service(I, S) :-
    insurance(I),
    medical_service(S),
    \+ covers(I, S).



