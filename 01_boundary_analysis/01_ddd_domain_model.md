# FemaleFit DDD Domain Model — Phase 04A

## Result

The evidence supports **seven validated bounded-context candidates and six preliminary candidates**, without selecting any service. Craft Catalog and Ordering are core-domain candidates; Identity, Payment, and regional lookup are generic capabilities; the remaining capabilities support the commerce flow or are incomplete secondary capabilities. Folder names were not used as domain boundaries.

## Evidence and decision method

The evidence chain is business ground truth → process → endpoint → handler/function → model/table → entity/aggregate hypothesis → bounded-context candidate. Evidence precedence is:

1. frozen business ground truth and scope decisions;
2. observed source behavior and route/function/model references;
3. active schema, PK/FK, and table access;
4. runtime baseline evidence for executability only;
5. interpretation, explicitly marked as a candidate rather than fact.

The detailed auditable rows are in `03_evidence_traceability_matrix.csv`. A route prefix, controller filename, GORM model package, or table cluster alone is insufficient.

## Business objective and ubiquitous language

FemaleFit supports e-commerce for women's sports products. The active actors are **Admin** and **User/Buyer**. Frozen terms are: Craft = product; User = buyer; Order = checkout/ordering record; Payment = Midtrans payment. Seller/Tenant and store-profile language is legacy contamination, not active ubiquitous language.

## Subdomain classification

| Subdomain type | Capability | Interpretation | Evidence and limitation |
|---|---|---|---|
| Core Domain | Craft Catalog | Product definition, discovery, Category, Image, and the current Size/Stock view directly express the product proposition | BGQ-08–10; `/api/craft/*`; `craft`, `craft_gambar`, `master_kategori_craft`, `craft_size`, `master_size` |
| Core Domain | Ordering/Checkout | Converts purchase intent into the commercial transaction and lifecycle record | BGQ-14–17; `/api/craft/:id/checkout`; `/api/payment/create`; `transaksi`, `transaksi_detail` |
| Supporting Subdomain | Profile | Maintains buyer information used by authentication, Catalog reads, and checkout | `profile_users`; `/api/profile/*`; seller/store fields excluded |
| Supporting Subdomain | Inventory variant | Manages Size/Stock availability if separated from Catalog | `craft_size`, `master_size`; stock is currently changed by payment creation, so the boundary is preliminary |
| Supporting Subdomain | Cart | Persists purchase intention and prepares checkout | BGQ-13; `keranjang_craft`; `/api/keranjang/*` |
| Supporting Subdomain | Shipping/Fulfilment | Quotes, books, and tracks delivery and order fulfilment | `/api/jne/*`; fulfilment status handlers; JNE Mock is research infrastructure, not domain evidence |
| Supporting Subdomain | Promotion | Voucher, Event, and promotional pricing; Slider placement is unresolved | BGQ-27; `voucher`, `events`, `event_products`, `event_participants`, `slider` |
| Supporting Subdomain | Refund/Cancellation | Handles cancellation and refund requests around an Order | `refund`; cancellation endpoints; capability is incomplete |
| Supporting Subdomain | Communication | Buyer/product conversation support | `chat_room`, `chat_message`; in development and seller-contaminated |
| Generic Subdomain | Identity & Access | Registration, login, OTP, tokens, and authorization are common platform capabilities | `/api/auth/*`; `users`, `tokens` |
| Generic Subdomain | Payment | Gateway initiation/reconciliation is a generic integration; the table is currently embedded in Ordering | Midtrans SDK; payment fields in `transaksi`; separation remains an alternative |
| Generic Subdomain | Address/Geography | Buyer address plus province/regency/district/village lookup supports checkout/shipping | BGQ-26; `alamat` and four regional master tables; immutable order snapshot absent |
| Generic Subdomain | Notification | Delivery of admin/user notifications through FCM and an inbox | `admin_notifications`; `users.fcm_token`; in development |

This classification describes business role, not extraction priority.

## Business capabilities and bounded-context candidates

| Candidate | Capability | Scope | Status | Principal evidence |
|---|---|---|---|---|
| C01 Identity & Access | Register, authenticate, verify, authorize | Primary | `VALIDATED_CANDIDATE` | 28 Identity endpoints; `auth/*.go`; `users`, `tokens` |
| C02 User Profile | Maintain buyer profile | Primary | `VALIDATED_CANDIDATE` | `/api/profile/*`; `ProfileUsers`; `profile_users` |
| C03 Craft Catalog | Define, publish, find, and view Craft including Category/Image and current Size/Stock view | Primary | `VALIDATED_CANDIDATE` | Craft/Category/Image/Size routes and tables; BGQ-08–10; Phase 03 smoke |
| C04 Inventory | Manage Size/Stock independently | Primary sensitivity variant | `PRELIMINARY` | `craft_size`, `master_size`; cross-writes from payment |
| C05 Shopping Cart | Persist and revise purchase intent | Primary | `VALIDATED_CANDIDATE` | `/api/keranjang/*`; `keranjang_craft`; BGQ-13 |
| C06 Ordering & Checkout | Create and progress an Order | Primary | `VALIDATED_CANDIDATE` | checkout and transaction routes; `transaksi`, `transaksi_detail` |
| C07 Payment | Initiate and reconcile gateway payment | Primary | `VALIDATED_CANDIDATE` | Midtrans SDK calls and payment fields; BGQ-14/19 |
| C08 Shipping/Fulfilment | Quote, create, and track delivery | Primary | `VALIDATED_CANDIDATE` | `/api/jne/*`; JNE models/services; fulfilment handlers |
| C09 Promotion | Manage incentives/campaigns/content | Secondary/static | `PRELIMINARY` | Voucher/Event/Slider sources; BGQ-27 |
| C10 Communication | Manage conversation rooms/messages | Secondary/static | `PRELIMINARY` | `/api/chat/*`; chat tables; BGQ-29 |
| C11 Address & Geography | Maintain buyer destinations and regional lookup | Supporting evidence | `PRELIMINARY` | `/api/wilayah/*`; address/region tables; BGQ-26 |
| C12 Notification | Persist and deliver notifications | Secondary/static | `PRELIMINARY` | admin inbox routes; FCM services; BGQ-30 |
| C13 Refund & Cancellation | Cancel orders and record refund requests | Secondary/static | `PRELIMINARY` | cancellation routes; `refund`; BGQ-23/24 |

`VALIDATED_CANDIDATE` means the capability and enough implementation evidence exist to include it in the Phase 04B comparison. It does not mean the boundary is selected, independently deployable, or free of ambiguity.

## Entities and aggregate hypotheses

| Candidate | Entities evidenced by identity/lifecycle | Aggregate root candidate | Member/entity candidates | Invariant evidence and caveat |
|---|---|---|---|---|
| C01 | User, Token | User/Account | Token, OTP state | Registration/login updates account and token state; Profile is shared and boundary is not code-enforced |
| C02 | ProfileUsers | User Profile | profile attributes | `id_profile` and profile update lifecycle; legacy store fields are excluded |
| C03 | Craft, CraftGambar, MasterKategoriCraft | Craft | Image, Category; Size/Stock only in Alternative 1 | Craft CRUD and detail compose these records; Review/Search ownership remains open |
| C04 | CraftSize, MasterSize | Stock-by-Craft-Size | Size | Stock invariant is checked/decremented in payment code, so control is not localized |
| C05 | KeranjangCraft | Cart (logical root by User) | Cart item | Items share a buyer and refer to Craft/Size; no explicit Cart header exists |
| C06 | Transaksi, TransaksiDetail | Order (`Transaksi`) | Order line | Order number is PK and details use FK; payment/shipping state is embedded |
| C07 | Payment state embedded in Transaksi | Payment attempt (candidate only) | Snap token, VA/bank metadata | No separate payment table or independent root; strongest counterevidence to separation |
| C08 | JNEDestination; shipment state embedded in Transaksi; optional JNE job/tariff rows | Shipment (candidate only) | quote, AWB, tracking state | Shipment identifiers live on Order; external JNE supplies operational data |
| C09 | Voucher, Event, EventProduct, EventParticipant, Slider | Voucher and Event | campaign product/participant | Voucher/Event have separate lifecycles; Slider has no proven shared invariant |
| C10 | ChatRoom, ChatMessage | ChatRoom | Message | `chat_message.chat_room_id` FK and room-based send/read flow |
| C11 | Alamat and regional masters | Address | region identifiers | Address has identity and is mutable; transaction stores only a reference |
| C12 | AdminNotification | Notification | delivery target/token reference | Inbox state has identity; FCM token remains on User |
| C13 | Refund; Transaksi cancellation state | Refund request | compensation state (not explicit) | Refund links to transaction, but the lifecycle and compensations are incomplete |

These are aggregate **candidates**, not statements that current database transactions enforce aggregate boundaries.

## Value-object finding

No domain Value Object is proven in the current implementation. Money is represented by primitive numeric fields; address is a mutable entity with `id_address`; JWT claims and JNE response structs are transport/security DTOs; transaction number, voucher code, AWB, and email are scalar concepts without immutable equality-based domain types. They may become Value Object candidates in later design, but Phase 04A records `NO_PROVEN_VALUE_OBJECT` and awards no DDD evidence for them.

## Domain-event candidates

The code mainly uses synchronous calls and status mutations; it has no domain-event abstraction. The following are evidence-based event **candidates** for explaining context relationships, not implemented event contracts:

| Event candidate | Producer candidate | Observed trigger | Observed/expected consumers | Evidence and qualification |
|---|---|---|---|---|
| `UserRegistered` | C01 | successful registration | C02 | `auth.RegisterUserWithOTP` creates User/Profile/Token in one implementation flow |
| `CraftCreated` / `CraftUpdated` | C03 | Craft mutation | C12; C09 | `controller/craft.go:25`; notification is direct/best-effort, not an event bus |
| `CartItemAdded` | C05 | add/update cart row | checkout/order preparation | `controller/keranjang.go:12`; no published event |
| `OrderCreated` / `PaymentRequested` | C06/C07 shared orchestration | `CreatePayment` persists transaction then invokes Snap | Payment/Inventory/Cart | `controller/payment_price.go:119-240`; producer boundary depends on Alternative A/B |
| `StockReduced` | C03 or C04 | authoritative payment creation | Ordering | `controller/payment_price.go:203-210`; ownership depends on Catalog/Inventory variant |
| `PaymentSettled` | C07 | callback maps gateway settlement | C06/C08 | `controller/transaksi.go:380+`; authenticity/idempotency limitations remain |
| `OrderPacked` / `OrderShipped` | C06/C08 | status 2→3 handlers | Shipping/tracking | `controller/transaksi.go:3017`, `:3201` |
| `VoucherApplied` | C09 | price calculation and quota decrement | C06/C07 | `controller/payment_price.go:151-165`; direct call/data mutation |
| `MessageSent` | C10 | room message creation | chat participants/C12 | `controller/chats.go:241`; Notification relation not business-final |
| `RefundRequested` | C13 | packed-order cancellation/refund path | C06/C07 | `controller/transaksi.go:1487`; lifecycle incomplete |

## DDD validity limits

- Physical foreign keys understate logical dependencies, especially address, order lines to Craft/Size, and event products to Craft.
- Shared `model` and `config.DB` packages are technical implementation choices, not proof of a DDD Shared Kernel.
- Current synchronous imports/calls show dependency direction, not desired upstream ownership.
- No team topology or independent domain reviewer is available; Customer/Supplier and Conformist labels in the context map remain preliminary.
- Secondary/in-development features are retained to avoid survivorship bias but cannot drive primary runtime conclusions.

