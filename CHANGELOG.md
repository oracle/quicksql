# Change Log

The format is based on [Keep a Changelog](http://keepachangelog.com/)
and this project adheres to [Semantic Versioning](http://semver.org/).

## [1.2.20] - 2026-12-08

Keep the generated non-default options label as a Quick SQL comment (#70).

## [1.2.19] - 2026-12-08

Fixed vectorNNN dimensions losing their final digit (#71).

## [1.2.18] - 2026-12-08

Fixed column type inference from bracketed comment text (#86).
Fixed VECTOR modifiers being interpreted as part of column names (#88).

## [1.2.17] - 2026-12-08

Fixed /nn handling with deferred foreign keys (#87).
Added VECTOR dimensions, formats, and storage options (#88).

## [1.2.16] - 2026-12-08

Fixed invalid foreign key identifiers for non-ASCII table names (#90).
 
## [1.2.0] - 2023-11-8
  
[Compatible API amendments](https://github.com/oracle/quicksql/issues/23)

The former calls `toDDL` and `toERD`
```
   let output = toDDL(input,opt);
```
are encouraged to be replaced with

```
   let qsql = new quicksql(input,opt); // parse once only
   let output = qsql.getDDL();
   let errors = qsql.getErrors();
```

## [1.2.1] - 2024-2-8

Issues up to #51

Further Json to QSQL parsing progress

Performance optimization: from 12 sec down to 4.5 sec for 1000 line QSQL schema definition 
in test/profile.js (test for pk-fk chain of 333 tables, 3 column each; 268 ms for chain of
50 tables, 20 columns each).

## [1.2.2] - 2024-2-15

Issue #52

Fixed invalid 'Misaligned Table ...' error, exhibited in vscode QSQL extension (yet to be published).


## [1.2.4] - 2024-2-22

NPX command

Error diagnostic fixes

## [1.2.10] - 2024-3-22

#41

## [1.2.11] - 2024-3-22

#57
#62
#63

## [1.2.12] - 2024-4-2

Misindented error diagnostics, one more time
Table and column directive syntax check

## [1.2.14] - 2024-9-22

#65 
#67
#84 

## [1.2.15] - 2024-9-24

#71
#78

