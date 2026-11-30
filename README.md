# HEALTH INSURANCE AWARENESS SYSTEM

# MEMBERS-   Jane Thananga  C026-01-0953 , Paul Ogutu C026-01-0953
# https://github.com/jenny-25-ux


## 1. Project Description

The Health Insurance Awareness System is a Prolog-based knowledge representation and reasoning project designed to help people understand the relationship between health insurance schemes, medical services and health facilities.

The project addresses the problem of people in communities who do not have enough information about the medical services covered by their health insurance and the facilities that offer those services.

The system uses facts and logical rules to represent health insurance information and answer queries about medical service coverage and available health facilities.

## 2. Objectives

The main objectives of this project are:

- To represent health insurance information using Prolog facts.
- To identify different medical services.
- To represent health facilities and the services they offer.
- To determine which medical services are recorded as covered by an insurance scheme.
- To identify health facilities offering services recorded as covered.
- To demonstrate how logic programming can solve real-world information problems.

## 3. Technologies Used

- **Programming Language:** Prolog
- **Prolog Interpreter:** SWI-Prolog
- **Code Editor:** Visual Studio Code
- **Knowledge Representation Technique:** Facts and Rules
- **Reasoning Approach:** Logical inference

## 4. Knowledge Base

The system uses facts and rules to store and process information.

### A. Facts

Facts represent information stored in the knowledge base.

Examples include:

- Insurance schemes such as SHIF and private insurance.
- Medical services such as consultation, maternity, laboratory tests, medication, emergency care and surgery.
- Health facilities such as Nyeri County Referral Hospital and Karatina Sub-County Hospital.
- Insurance coverage information.
- Services offered by health facilities.

Example:

```prolog
insurance(shif).
medical_service(maternity).
covers(shif, maternity).
```

### B. Rules

Rules define relationships and allow the system to reason using stored facts.

The project uses the following rules:

**1. Covered Service**

Determines whether an insurance scheme covers a particular medical service.

```prolog
covered_service(Insurance, Service) :-
    insurance(Insurance),
    medical_service(Service),
    covers(Insurance, Service).
```

**2. Accessible Facility**

Identifies a health facility that offers a service recorded as covered by an insurance scheme.

```prolog
accessible_facility(Insurance, Facility, Service) :-
    covers(Insurance, Service),
    offers(Facility, Service),
    health_facility(Facility).
```

**3. Uncovered Service**

Identifies medical services for which no coverage fact exists in the knowledge base.

```prolog
uncovered_service(Insurance, Service) :-
    insurance(Insurance),
    medical_service(Service),
    \+ covers(Insurance, Service).
```
## C. Sample Queries

**Query 1: Display available insurance schemes**

```prolog
insurance(X).
```

**Query 2: Display medical services**

```prolog
medical_service(Service).
```

**Query 3: Check whether SHIF covers maternity services**

```prolog
covers(shif, maternity).
```

**Query 4: Find facilities offering maternity services covered by SHIF**

```prolog
accessible_facility(shif, Facility, maternity).
```

**Query 5: Identify services without coverage facts in the knowledge base**

```prolog
uncovered_service(shif, Service).
```

## 7. Project Limitations

- The system only provides information entered into its knowledge base.
- The accuracy of the results depends on the accuracy and completeness of the stored facts.
- The current version does not handle all insurance policies, benefit limits, referrals, exemptions or additional charges.
- The sample coverage and facility information has not been verified against current official insurance and facility records.

The system is an academic demonstration and should not be treated as an official source of insurance eligibility or medical advice.

## 8. Future Improvements

The system can be improved by:

- Adding more health insurance schemes.
- Including more health facilities.
- Updating coverage information using verified official sources.
- Including insurance registration and eligibility information.
- Adding information about exemptions, co-payments and benefit limits.
- Developing a graphical user interface for easier interaction.

## 9. Conclusion

The Health Insurance Awareness System demonstrates how Prolog and logical reasoning can be applied to address a real-world community problem.

By representing information through facts and rules, the system can answer questions about insurance coverage and health facilities. It also demonstrates the application of Knowledge Representation and Reasoning in developing intelligent information systems.