-- AGenNext Artifact Publication Review v1
-- Native review records for artifact publication recommendations.
-- Agent-Review owns review records. Agent-Platform owns final approval.

DEFINE TABLE artifact_publication_review_v1 SCHEMAFULL;

DEFINE FIELD artifact_kind ON TABLE artifact_publication_review_v1 TYPE record<artifact_kind>;
DEFINE FIELD artifact_record ON TABLE artifact_publication_review_v1 TYPE any;
DEFINE FIELD artifact_version ON TABLE artifact_publication_review_v1 TYPE option<string>;

DEFINE FIELD source_repository ON TABLE artifact_publication_review_v1 TYPE option<string>;
DEFINE FIELD source_path ON TABLE artifact_publication_review_v1 TYPE option<string>;
DEFINE FIELD source_commit_sha ON TABLE artifact_publication_review_v1 TYPE option<string>;
DEFINE FIELD source_hash ON TABLE artifact_publication_review_v1 TYPE option<string>;

DEFINE FIELD grammar_passed ON TABLE artifact_publication_review_v1 TYPE bool DEFAULT false;
DEFINE FIELD graph_alignment_passed ON TABLE artifact_publication_review_v1 TYPE bool DEFAULT false;
DEFINE FIELD recommendation ON TABLE artifact_publication_review_v1 TYPE string ASSERT $value INSIDE ["publish", "revise", "reject"];
DEFINE FIELD recommendation_reason ON TABLE artifact_publication_review_v1 TYPE option<string>;
DEFINE FIELD reviewer ON TABLE artifact_publication_review_v1 TYPE option<string>;

DEFINE FIELD reviewed_at ON TABLE artifact_publication_review_v1 TYPE datetime DEFAULT time::now();
DEFINE FIELD created_at ON TABLE artifact_publication_review_v1 TYPE datetime DEFAULT time::now();

DEFINE INDEX artifact_publication_review_v1_kind ON TABLE artifact_publication_review_v1 FIELDS artifact_kind;
DEFINE INDEX artifact_publication_review_v1_source ON TABLE artifact_publication_review_v1 FIELDS source_repository, source_path, source_commit_sha;

DEFINE FUNCTION fn::artifact_publication_review_v1_can_publish($review: record<artifact_publication_review_v1>) {
  LET $r = SELECT * FROM ONLY $review;

  RETURN $r.grammar_passed = true
    AND $r.graph_alignment_passed = true
    AND $r.recommendation = "publish";
};
