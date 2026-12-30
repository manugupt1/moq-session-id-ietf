---
title: "Session Identification for Media over QUIC Transport"
abbrev: MOQT Session ID
docname: draft-gupta-moq-session-id-latest
date: {DATE}
category: std
ipr: trust200902
area: "Web and Internet Transport"
submissionType: IETF
workgroup: "Media Over QUIC"
keyword:
  - media over quic
  - session identification
  - telemetry correlation
venue:
  github: "manugupt1/moq-session-id-ietf"
  latest: "https://manugupt1.github.io/moq-session-id-ietf/draft-gupta-moq-session-id.html"
stand_alone: yes
smart_quotes: no
pi: [toc, sortrefs, symrefs, docmapping]
author:
  - ins: M. Gupta
    name: Manu Gupta
    organization: Oracle
    email: manu.mg.gupta@oracle.com
  - ins: Y. Lin
    name: Yuchieh Lin (Joe Lin)
    organization: Oracle
    email: joe.lin@oracle.com
  - ins: M. English
    name: Mike English
    organization: Cloudflare
    email: menglish@cloudflare.com
normative:
  MOQT-18:
    title: Media over QUIC Transport
    author:
      - ins: S. Nandakumar
      - ins: V. Vasiliev
      - ins: I. Swett
      - ins: A. Frindell
    date: 2026-05-12
    seriesinfo:
      Internet-Draft: draft-ietf-moq-transport-18
    target: https://datatracker.ietf.org/doc/html/draft-ietf-moq-transport-18
  MOQT-19:
    title: Media over QUIC Transport
    author:
      - ins: S. Nandakumar
      - ins: V. Vasiliev
      - ins: I. Swett
      - ins: A. Frindell
    date: 2026-07-06
    seriesinfo:
      Internet-Draft: draft-ietf-moq-transport-19
    target: https://datatracker.ietf.org/doc/html/draft-ietf-moq-transport-19
  MOQT-20:
    title: Media over QUIC Transport
    author:
      - ins: S. Nandakumar
      - ins: V. Vasiliev
      - ins: I. Swett
      - ins: A. Frindell
    date: 2026-08-31
    seriesinfo:
      Internet-Draft: draft-ietf-moq-transport-20
    target: https://datatracker.ietf.org/doc/html/draft-ietf-moq-transport-20
  MOQT-21:
    title: Media over QUIC Transport
    author:
      - ins: S. Nandakumar
      - ins: V. Vasiliev
      - ins: I. Swett
      - ins: A. Frindell
    date: 2026-09-08
    seriesinfo:
      Internet-Draft: draft-ietf-moq-transport-21
    target: https://datatracker.ietf.org/doc/html/draft-ietf-moq-transport-21
  MOQT-22:
    title: Media over QUIC Transport
    author:
      - ins: S. Nandakumar
      - ins: V. Vasiliev
      - ins: I. Swett
      - ins: A. Frindell
    date: 2026-10-01
    seriesinfo:
      Internet-Draft: draft-ietf-moq-transport-22
    target: https://datatracker.ietf.org/doc/html/draft-ietf-moq-transport-22
  MOQT-23:
    title: Media over QUIC Transport
    author:
      - ins: S. Nandakumar
      - ins: V. Vasiliev
      - ins: I. Swett
      - ins: A. Frindell
    date: 2026-11-02
    seriesinfo:
      Internet-Draft: draft-ietf-moq-transport-23
    target: https://datatracker.ietf.org/doc/html/draft-ietf-moq-transport-23
  RFC2119:
    title: Key words for use in RFCs to Indicate Requirement Levels
    author:
      - ins: S. Bradner
    date: 1997-03
    seriesinfo: {RFC: 2119, BCP: 14, DOI: 10.17487/RFC2119}
    target: https://www.rfc-editor.org/rfc/rfc2119
  RFC8174:
    title: Ambiguity of Uppercase vs Lowercase in RFC 2119 Key Words
    author:
      - ins: B. Leiba
    date: 2017-05
    seriesinfo: {RFC: 8174, BCP: 14, DOI: 10.17487/RFC8174}
    target: https://www.rfc-editor.org/rfc/rfc8174
informative:
  AUTHORING-ETHICS:
    title: Ethical aspects of RFC authorship
    author:
      - ins: B. E. Carpenter
        name: Brian E. Carpenter
    date: 2026-04-11
    seriesinfo:
      Internet-Draft: draft-carpenter-rswg-authoring-ethics-00
    target: https://www.ietf.org/archive/id/draft-carpenter-rswg-authoring-ethics-00.html
  RFC9000:
    title: "QUIC: A UDP-Based Multiplexed and Secure Transport"
    author:
      - ins: J. Iyengar
      - ins: M. Thomson
    date: 2021-05
    seriesinfo: {RFC: 9000, DOI: 10.17487/RFC9000}
    target: https://www.rfc-editor.org/rfc/rfc9000

--- abstract

This document defines the SESSION_ID Setup Option for Media over QUIC
Transport (MOQT). Either endpoint can propose a Session ID. A client
can also ask the server to generate one. Both endpoints can use the
selected ID to correlate telemetry for one MOQT session. For example,
an operator can compare playback reports from a subscriber with
delivery records from a relay.

--- middle

# Introduction

Both endpoints of a MOQT session can collect telemetry. Without a
shared identifier, an operator can have difficulty matching records
from the two endpoints.

For example, a subscriber reports a playback stall and provides the
Session ID from the player log. The operator can use that ID to find
the relay's delivery records for the session and check when the relay
sent each media object.

An original publisher can use the same mechanism when it connects to a
relay. For example, the publisher can log when it sends the first object
of a track. The relay can log when it receives that object. The operator
can use the Session ID to find both sets of records and the track and
object identifiers to match the two events.

Either endpoint can propose a Session ID in SETUP. If both endpoints
send proposals before receiving the other endpoint's SETUP, they
select the client's ID. A client can also request a server-generated
ID by sending an empty SESSION_ID option.

The Session ID describes one MOQT session between a client and a server.
It does not identify a user, device, track, subscription, or application
session that continues across reconnects. It is not a QUIC Connection ID.

## Conventions and Definitions

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT",
"SHOULD", "SHOULD NOT", "RECOMMENDED", "NOT RECOMMENDED", "MAY", and
"OPTIONAL" in this document are to be interpreted as described in
BCP 14 {{RFC2119}} {{RFC8174}} when, and only when, they appear in all
capitals, as shown here.

The terms Relay, Session, Track, Object, and Setup Option have the
meanings defined by the negotiated MOQT version (see {{compatibility}}).

Client
: The endpoint that initiates a MOQT session. A media player, an
  original publisher, or a relay can act as the client.

Server
: The endpoint that accepts a MOQT session. A relay can act as the
  server on one session and as the client on another.

# Identifier Definition {#identifier}

A Session ID is an opaque 16-byte value. The generating endpoint MUST
choose a fresh ID for each MOQT session. It MUST NOT reuse an ID from
another session or use a value that consists of 16 zero bytes.

The endpoint SHOULD use a cryptographically secure random number
generator. It MAY use an application-generated identifier for the
session as all or part of the 16-byte value. The privacy requirements
in {{security}} apply to both methods.

Once the endpoints select a Session ID as specified in {{negotiation}},
they MUST keep that ID for the rest of the session. A QUIC path migration
or a change of QUIC Connection ID does not change the Session ID
{{RFC9000}}. A new session after GOAWAY
or a reconnect requires a new value.

Transport retransmission does not create a new MOQT session. If the
transport rejects early data and the client resends SETUP in the same
connection attempt, the client MUST repeat its original choice. It
resends the same ID, repeats the empty request, or omits the option
as it did in the first SETUP.

# SESSION_ID Setup Option {#session-id-option}

SESSION_ID is a MOQT Setup Option with Option Type TBD1 (odd). Its
value is a byte string of either zero or 16 bytes.

| Sender | Length in bytes | Meaning |
|:-------|:----------------|:--------|
| Client | 16 | The client proposes a Session ID. |
| Client | 0 | The client asks the server to generate the Session ID. |
| Server | 16 | The server proposes a Session ID. |

An empty value contains no ID bytes. A client that omits SESSION_ID
does not request an ID. These rules apply to native QUIC and
WebTransport.

## Negotiation and Ordering {#negotiation}

Each endpoint MAY include SESSION_ID in SETUP. An endpoint MUST NOT
include the option more than once.

Either endpoint MAY propose a Session ID in its SETUP without waiting
for the peer's SETUP. An endpoint that receives a valid Session ID
before sending its own SETUP MUST adopt that ID and MUST omit
SESSION_ID from its SETUP.

A client MAY request a server-generated ID by sending an empty
SESSION_ID option. A client making this request MUST NOT wait for
the server's SETUP. A server that accepts the request MUST supply
an ID in its SETUP. If the server has already sent SETUP, it MUST NOT
send a second SETUP. Any ID it already supplied satisfies the request.

After exchanging SETUP messages, both endpoints select the Session ID
from the valid options they sent and received. If only one endpoint
supplies an ID, both endpoints MUST use that ID. If neither supplies
an ID, the session continues without a shared ID.

If both endpoints supply a Session ID, the client-provided Session ID
MUST take precedence. The server MAY record the association between
its proposed Session ID and the selected Session ID for telemetry
correlation. This specification does not require the server to retain
the proposed Session ID.

The table assumes that both endpoints support SESSION_ID. A and B
represent valid 16-byte IDs. An absent option does not confirm that
the peer supports SESSION_ID.

| Client SETUP | Server SETUP | Selected Session ID |
|:-------------|:-------------|:--------------------|
| A | Absent | A |
| Absent | B | B |
| A | B | A |
| Empty | B | B |
| Empty | Absent | None |
| Absent | Absent | None |

Either endpoint can maintain a local identifier for its own records.
This extension does not require endpoints to delay other requests
while waiting for a Session ID.

## Processing Rules {#processing}

An endpoint that supports SESSION_ID MUST validate the received option
before applying {{negotiation}}. If the exchange selects an ID, the
endpoint MUST make the selected ID available to the application as
session metadata.

A SESSION_ID value is malformed if its length is neither 0 nor 16
bytes, if a server sends an empty value, or if all 16 bytes are zero.
A supporting receiver MUST close the session with the error for a
malformed Key-Value-Pair defined by the negotiated MOQT version
(see {{compatibility}}).

A supporting receiver MUST close the session with PROTOCOL_VIOLATION
if it receives more than one SESSION_ID option in a single SETUP.

An endpoint that does not recognize SESSION_ID ignores the option,
including duplicates, as required by MOQT.

## Early Data {#early-data}

A client MAY include SESSION_ID when SETUP is sent in 0-RTT under the
rules of MOQT. A server that accepts a replayed request for an ID
MUST generate a fresh ID for each distinct session. Replayed early
data can repeat a client-supplied identifier on more
than one server-side connection attempt. A server MUST keep its local
connection and session records distinct even when the identifiers match.
It MUST NOT use the value as proof of freshness or to suppress a request
as a duplicate. The identifier does not change the replay properties of
any MOQT operation.

# Relay and Observability Behavior {#observability}

A Session ID applies only to the session for which it was generated.
A relay MUST NOT forward the ID to a downstream or upstream relay, or
to any peer on another MOQT session. A relay that generates an ID for
a requesting client returns it only on that client's session.

A relay MAY record the Session ID in logs and trace spans. It MAY
export the ID with a telemetry record to a metrics collector, subject
to {{security}}. For example, a relay can attach the ID to an exemplar
for a delivery latency measurement. Using the ID as a label on every
measurement can create a separate time series for each session.

A relay can maintain a local mapping between requests on different
sessions. For example, one upstream subscription can serve several
downstream sessions. Each downstream session retains its own ID.

The Session ID MUST NOT change Track identity, Object identity, cache
keys, routing, or access decisions. It is not a credential or a resumption
token. An implementation MUST keep the Session ID separate
from its authoritative local session key.

## Identifying Subscriptions and Publications

All subscriptions and publications on one session share its Session ID.
To distinguish them, an endpoint can record the Session ID and the
Request ID of each SUBSCRIBE or PUBLISH request. For example, if a
subscriber requests audio and video on the same session, the relay can
use the Request ID of the video subscription to find the corresponding
delivery records.

An application can include the Session ID in logs and trace spans. It
can also record the client behavior under study, such as a change in
the selected video track. The Session ID lets an operator match that
decision to the requests that the relay received. The identifier alone
does not describe the client's behavior.

# SETUP Examples {#setup-example}

In these examples, both endpoints support SESSION_ID. A and B each
represent a 16-byte Session ID. Time runs from top to bottom. The
figures omit unrelated fields.

## Client Supplies the Session ID

The client proposes A. The relay receives A before it sends SETUP,
so it adopts A and omits SESSION_ID from its own SETUP.

~~~
Client                                  Relay
  | Generate A                            |
  |-- SETUP (SESSION_ID=A) -------------->|
  |                                       | Adopt A
  |<------------- SETUP (no SESSION_ID) --|
  | Use A                                 | Use A
  |-- SUBSCRIBE (video) ----------------->|
  |<---------------------- SUBSCRIBE_OK --|
  |<--------------------- Media Objects --|
~~~
{: #setup-sequence title="Client proposes A"}

## Client Requests a Relay-Generated Session ID

The client sends an empty SESSION_ID option. The relay acts as the
server. It receives the request before it sends its own SETUP, generates
a fresh 16-byte value (B), and returns it to the client.

~~~
Client                                  Relay
  |-- SETUP (SESSION_ID, Length=0) ------>|
  |                                       | Generate B
  |<-------------- SETUP (SESSION_ID=B) --|
  | Use B                                 | Use B
  |-- SUBSCRIBE (video) ----------------->|
  |<---------------------- SUBSCRIBE_OK --|
  |<--------------------- Media Objects --|
~~~
{: #relay-generated title="Client requests an ID from the relay"}

The client includes B in a playback report. The relay exports a
delivery latency sample with B to its metrics collector. The operator
can use B to find both records. If the relay opens another session
to obtain the video, it does not forward B.

## Relay Proposes an ID First

The relay sends SETUP with ID B. The client receives B before it
sends SETUP. It adopts B and omits SESSION_ID from its SETUP.
Both endpoints use B.

~~~
Client                                  Relay
  |                                       | Generate B
  |<-------------- SETUP (SESSION_ID=B) --|
  | Adopt B                               |
  |-- SETUP (no SESSION_ID) ------------->|
  | Use B                                 | Use B
~~~
{: #relay-first title="Relay proposes B first"}

## Client and Relay Send Competing Proposals

The client and relay each send SETUP before they receive the other
endpoint's message. The client's ID takes precedence, so both use A.

~~~
       Client                 Relay
       ------                 -----
       Generate A             Generate B
           |                      |
           v                      v
       Send SETUP (A)         Send SETUP (B)
           |                      |
           v                      v
       Receive SETUP (B)      Receive SETUP (A)
           |                      |
           v                      v
       Keep A                 Switch to A
           |                      |
           +----------+-----------+
                      v
               Session ID = A
~~~
{: #crossed-setup title="Both use the client's ID"}

The relay may have logged an event with B before it received A.
To link that event to later records, the relay can log a single
local `session_id_selected` event with `proposed_id=B` and
`selected_id=A`. The relay can then release B. This optional event
does not send a MOQT message.

All examples apply to native QUIC and WebTransport.

# Security and Privacy Considerations {#security}

Either peer can reuse or forge an identifier. An endpoint MUST
NOT use the value alone to authorize access, identify an authenticated
principal, merge sessions, or retrieve records for a requester. Access
to diagnostic records requires independent authorization.

A record that links a proposed ID to a selected ID can also link
telemetry collected before and after SETUP. Operators SHOULD apply
the same access and retention limits to that record as to the
underlying telemetry.

Fresh random values reduce accidental collisions and correlation across
sessions. Endpoints MUST NOT derive Session IDs from account names, device
identifiers, media names, network addresses, or other personal data.
An application-generated value MUST NOT contain a stable identifier
that links sessions. A fixed prefix reduces the number of bits available
to prevent collisions. Operators should account for this when they
choose an identifier format.

An endpoint SHOULD provide a way to disable transmission or recording of
the identifier. Operators SHOULD limit retention and access to records
that contain it. Although transport encryption protects SETUP in transit,
the receiving endpoint and any telemetry system to which it exports the
value can correlate records containing the same value.

An identifier can produce a distinct time series for every session if it
is used as a metric label. Implementations SHOULD avoid unbounded metric
labels based on Session IDs. They can use the value in bounded diagnostic
records, logs, or sampled spans instead.

Receivers MUST apply the validation in {{processing}} before
storing the option value. They SHOULD bound retained session metadata and
diagnostic indexes. The value MUST NOT be used as a file path or an
unescaped query expression. The replay requirements in {{early-data}}
apply even when a value appears unique.

# IANA Considerations {#iana}

This document requests one entry in the MOQT Setup Options registry
for SESSION_ID.

| Type | Name | Specification |
|:-----|:-----|:--------------|
| TBD1 (odd) | SESSION_ID | {{session-id-option}} |

The assigned type must be odd to select a length-prefixed byte value.
This document does not assign a numeric value. Implementations that need
an interoperable experimental codepoint should obtain a provisional
registration under the registry policy before deployment. There is no
private-use range for Setup Options.

This document requests no new message types or error codes.

# MOQT Version Compatibility {#compatibility}

This extension applies to MOQT drafts 18 through 23. Endpoints use
the SETUP message format and Setup Option encoding of the negotiated
MOQT version. The SESSION_ID values have the same meaning in all six
versions.

For a malformed SESSION_ID value, use the error in the following
table as specified in {{processing}}.

| MOQT version | Error |
|:-------------|:------|
| {{MOQT-18}} | KEY_VALUE_FORMATTING_ERROR |
| {{MOQT-19}} | KEY_VALUE_FORMATTING_ERROR |
| {{MOQT-20}} | KEY_VALUE_FORMATTING_ERROR |
| {{MOQT-21}} | KEY_VALUE_FORMATTING_ERROR |
| {{MOQT-22}} | KEY_VALUE_FORMATTING_ERROR |
| {{MOQT-23}} | MALFORMED_KEY_VALUE |

Other MOQT versions can use this extension if the transport
specification or a later revision of this document explicitly
declares compatibility.

--- back

# Acknowledgments

The authors welcome review of the scope, identifier lifetime, and
relationship to existing telemetry mechanisms.

## Use of Artificial Intelligence Tools {#ai-use}

This disclosure follows the proposed guidance in Section 9 of
{{AUTHORING-ETHICS}}, which is a work in progress.

OpenAI Codex was used to research sources, compare design alternatives,
generate substantial portions of the initial technical text and sequence
diagrams, and prepare and check rendered outputs. The assistance included
technical proposals and was not limited to editorial changes. Document
builds and reference checks do not establish protocol correctness or
interoperability.

The human authors retain responsibility for the document's content and
intellectual property matters. Before submission, they must review the
AI-assisted material, verify technical claims and references, check for
unacceptable copying, and acknowledge reused source material. This
statement records the review obligation; it does not assert that review
or approval by every co-author has already occurred.
