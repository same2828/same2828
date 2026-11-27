# Table of Contents

- [Table of Contents](#table-of-contents)
- [Delivery Framework](#delivery-framework)
  - [1. Requirements](#1-requirements)
    - [Functional (User) Requirements](#functional-user-requirements)
    - [Non-Functional (System) Requirements](#non-functional-system-requirements)
      - [CAP Theorem](#cap-theorem)
      - [Environment Constrain](#environment-constrain)
      - [Scalability](#scalability)
      - [Latency](#latency)
      - [Durability](#durability)
      - [Security](#security)
      - [Fault Tolerance](#fault-tolerance)
      - [Compliance](#compliance)
  - [2. Core Entities](#2-core-entities)
  - [3. API or System Interface](#3-api-or-system-interface)
    - [REST (Representational State Transfer)](#rest-representational-state-transfer)
    - [GraphQL](#graphql)
    - [RPC (Remote Procedure Call)](#rpc-remote-procedure-call)
    - [WebSockets/Server Sent Events](#websocketsserver-sent-events)
  - [4. DataFlow (Optional)](#4-dataflow-optional)
  - [5. High Level Design](#5-high-level-design)
  - [6. Deep Dives](#6-deep-dives)
- [Core Concepts](#core-concepts)
  - [Networking Essentials](#networking-essentials)
- [Key Technologies](#key-technologies)
  - [Api Gateway](#api-gateway)
  - [Load Balancers](#load-balancers)

# Delivery Framework

![](images/delivery-framework.svg)

## 1. Requirements

### Functional (User) Requirements

> Functional requirements are your "Users/Clients should be able to..." statements.

### Non-Functional (System) Requirements

Non-functional requirements are statements about the SYSTEM qualities that are important to your users.

> These can be phrased as "The system should be able to..." statements

#### CAP Theorem

Should your system prioritize consistency or availability?

Note: partition tolerance is a given in distributed systems (since network stability is always not guaranteed)

#### Environment Constrain

Are there any constraints on the environment in which your system will run?

For example, are you running on a mobile device with limited battery life?

Running on devices with limited memory or limited bandwidth (e.g. streaming video on 3G)

#### Scalability

All systems need to scale, but does this system have unique scaling requirements?

For example, does it have bursty traffic at a specific time of day? Are there events, like holidays, that will cause a significant increase in traffic?

Also consider the read vs write ratio here. Does your system need to scale reads or writes more

#### Latency

How quickly does the system need to respond to user requests? Specifically consider any requests that require meaningful computation. For example, low latency search when designing Yelp

#### Durability

How important is it that the data in your system is not lost? For example, a social network might be 8. **able** to tolerate some data loss, but a banking system cannot

#### Security

How secure does the system need to be? Consider data protection, access control, and compliance with regulations

#### Fault Tolerance

How well does the system need to handle failures? Consider redundancy, failover, and recovery mechanisms

#### Compliance

Are there legal or regulatory requirements the system needs to meet? Consider industry standards, data protection laws, and other regulations

## 2. Core Entities

These are the core entities that your API will exchange and that your system will persist in a Data Model

For our Twitter example, our core entities are rather simple:

- User
- Tweet
- Follow

## 3. API or System Interface

> Define the contract between your system and its users.

### REST (Representational State Transfer)

Uses HTTP verbs (GET, POST, PUT, DELETE) to perform CRUD operations on resources. This should be your default choice for most interviews.

### GraphQL

Allows clients to specify exactly what data they want to receive, avoiding over-fetching and under-fetching. Choose this when you have diverse clients with different data needs.

### RPC (Remote Procedure Call)

Action-oriented protocol (like gRPC) that's faster than REST for service-to-service communication. Use for internal APIs when performance is critical.

### WebSockets/Server Sent Events

WebSockets = **Bi-Directional used for Real-Time Bidirectional Communication**

Server Sent Events = **Uni-Directional used for Real-Time Push Communication**

## 4. DataFlow (Optional)

## 5. High Level Design

Now that you have a clear understanding of the requirements, entities, and API of your system, you can start to design the high-level architecture.

This consists of drawing boxes and arrows to represent the different components of your system and how they interact.

## 6. Deep Dives

Harden design by:

- Ensuring it meets all of your non-functional requirements
- Addressing edge cases
- Identifying and addressing issues and bottlenecks
- Improving the design based on probes from your interviewer.

# Core Concepts

## Networking Essentials

![](images/networking-layers.svg)

# Key Technologies

## Api Gateway

![](images/api-gateway.svg)

Handle cross-cutting concerns like **routing, authentication, rate limiting**

## Load Balancers

Layer 4 load balancers operate at the transport layer (TCP/UDP). They make routing decisions based on network information like IP addresses and ports, without looking at the actual content of the packets. **If you have persistent connections like websockets, you'll likely want to use an L4 load balancer**.

Layer 7 load balancers operate at the application layer, understanding protocols like HTTP. They can examine the actual content of each request and make more intelligent routing decisions. Layer 7 load balancers receive an application-layer request (like an HTTP GET) and forward that request to the appropriate backend server.

Algorithms: Round Robin or Least Connections
