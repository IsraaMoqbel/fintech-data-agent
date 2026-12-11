-- GENERATED FILE - do not edit by hand.
-- Regenerate with: npm run db:generate-seed
-- Synthetic data, seed=42. Rows: merchant_categories=12, merchants=60, customers=400, accounts=586, transactions=4000, fx_rates=2184

\set ON_ERROR_STOP on
SET client_encoding = 'UTF8';
BEGIN;

COPY finance.merchant_categories (id, name, mcc) FROM stdin;
1	Groceries	5411
2	Restaurants	5812
3	Airlines	4511
4	Hotels & Lodging	7011
5	Fuel	5541
6	Electronics	5732
7	Clothing & Apparel	5651
8	Utilities	4900
9	Streaming & Entertainment	4899
10	Healthcare	8062
11	Software & SaaS	5734
12	Transport & Rideshare	4121
\.

COPY finance.merchants (id, name, category_id, country) FROM stdin;
1	FreshCart Market	1	US
2	Anatolia Grocers	1	DE
3	GreenBasket	1	FR
4	Corner Pantry	1	US
5	Harvest Lane Foods	1	TR
6	Bosphorus Grill	2	GB
7	Olive & Thyme	2	TR
8	Noodle Theory	2	US
9	The Copper Pot	2	FR
10	Saffron House	2	GB
11	SkyBridge Airways	3	TR
12	Meridian Air	3	FR
13	BlueJet	3	AE
14	Atlas Wings	3	DE
15	Crescent Airlines	3	TR
16	Harbor View Hotels	4	GB
17	Nomad Stays	4	US
18	Grand Galata Hotel	4	US
19	Alpine Lodge Group	4	TR
20	CityNest Suites	4	GB
21	PetroLine	5	AE
22	QuickFuel	5	TR
23	Northway Energy	5	GB
24	RoadStar Fuel	5	TR
25	Delta Petrol	5	TR
26	VoltHub	6	TR
27	PixelPoint	6	TR
28	Circuit Corner	6	AE
29	NovaTech Store	6	GB
30	GadgetBay	6	TR
31	Thread & Needle	7	TR
32	UrbanWeave	7	FR
33	Kaftan Co.	7	GB
34	Denim District	7	AE
35	Mode Avenue	7	DE
36	CityPower	8	DE
37	AquaFlow Water	8	TR
38	NetStream Broadband	8	TR
39	GasNet Utilities	8	GB
40	Lumen Telecom	8	GB
41	StreamBox	9	TR
42	SoundWave Music	9	US
43	CinemaPass	9	TR
44	GameVault	9	DE
45	Podverse	9	US
46	CarePoint Clinic	10	FR
47	MedPlus Pharmacy	10	GB
48	Bright Smile Dental	10	TR
49	VitalLabs	10	TR
50	Wellness Hub	10	TR
51	CloudDesk	11	TR
52	Ledgerly	11	US
53	Shipfast Hosting	11	US
54	DataPilot	11	US
55	Formsmith	11	FR
56	RideNow	12	TR
57	MetroCard Transit	12	NL
58	CityCab	12	DE
59	ScootGo	12	NL
60	RailLink	12	TR
\.

COPY finance.customers (id, full_name, email, country, segment, created_at) FROM stdin;
1	Clara Haddad	clara.haddad1@example.com	TR	premium	2023-04-03 21:58:19+00
2	Layla Mansour	layla.mansour2@example.com	FR	retail	2023-10-03 04:53:51+00
3	Daan Arslan	daan.arslan3@example.com	NL	retail	2025-02-18 04:16:41+00
4	Fatima Jansen	fatima.jansen4@example.com	TR	retail	2025-05-04 22:35:22+00
5	Anna Şahin	anna.sahin5@example.com	TR	retail	2026-01-01 12:20:40+00
6	Pablo Smith	pablo.smith6@example.com	TR	business	2023-07-17 15:39:13+00
7	Tariq Mansour	tariq.mansour7@example.com	FR	retail	2024-02-16 17:01:44+00
8	Isla Martin	isla.martin8@example.com	TR	premium	2023-12-02 04:32:48+00
9	Fatima Walker	fatima.walker9@example.com	US	retail	2023-08-09 08:13:05+00
10	Yara Hamdan	yara.hamdan10@example.com	US	business	2025-11-19 20:31:33+00
11	Burak Hughes	burak.hughes11@example.com	FR	premium	2023-05-13 11:21:40+00
12	Can Taylor	can.taylor12@example.com	US	retail	2023-07-29 01:04:24+00
13	Emre de Vries	emre.devries13@example.com	TR	premium	2023-05-01 18:42:22+00
14	Grace Mansour	grace.mansour14@example.com	FR	retail	2025-09-24 10:37:12+00
15	Lukas Kaya	lukas.kaya15@example.com	NL	retail	2025-11-01 00:08:26+00
16	Burak Walker	burak.walker16@example.com	TR	retail	2025-12-24 02:13:34+00
17	Léa Taylor	lea.taylor17@example.com	AE	business	2025-05-27 05:35:54+00
18	Olivia García	olivia.garcia18@example.com	NL	retail	2024-05-19 05:53:13+00
19	Tariq Walker	tariq.walker19@example.com	US	retail	2023-01-10 16:29:08+00
20	Burak Taylor	burak.taylor20@example.com	NL	retail	2023-01-08 19:40:00+00
21	Zeynep Laurent	zeynep.laurent21@example.com	US	retail	2024-08-28 18:57:50+00
22	Mehmet Demir	mehmet.demir22@example.com	GB	retail	2023-04-14 11:40:01+00
23	Pablo Aydın	pablo.aydin23@example.com	NL	retail	2025-03-02 09:16:35+00
24	Emma Hughes	emma.hughes24@example.com	AE	retail	2024-06-26 21:04:56+00
25	Yara Khalil	yara.khalil25@example.com	AE	premium	2025-10-07 02:18:33+00
26	Hugo Rossi	hugo.rossi26@example.com	GB	retail	2023-11-07 13:08:18+00
27	Pablo Öztürk	pablo.ozturk27@example.com	US	business	2026-02-22 03:34:40+00
28	Hugo Çelik	hugo.celik28@example.com	TR	retail	2024-04-26 07:13:58+00
29	Burak Jansen	burak.jansen29@example.com	TR	retail	2025-06-05 04:30:21+00
30	Lucía Hamdan	lucia.hamdan30@example.com	US	retail	2024-08-25 22:57:07+00
31	Daan Romero	daan.romero31@example.com	US	business	2024-02-15 16:57:53+00
32	Daan Darwish	daan.darwish32@example.com	DE	business	2023-07-07 21:39:20+00
33	Omar Şahin	omar.sahin33@example.com	FR	retail	2026-01-18 12:13:16+00
34	Clara Nasser	clara.nasser34@example.com	US	business	2024-07-22 11:54:13+00
35	Mateo Romero	mateo.romero35@example.com	DE	retail	2024-05-04 03:09:01+00
36	Lukas Hughes	lukas.hughes36@example.com	US	retail	2024-02-07 12:49:58+00
37	Burak Haddad	burak.haddad37@example.com	GB	retail	2025-01-24 09:01:00+00
38	Yara Darwish	yara.darwish38@example.com	GB	retail	2025-01-21 07:53:03+00
39	Huda Müller	huda.muller39@example.com	TR	retail	2024-04-05 17:38:18+00
40	Sophie Nasser	sophie.nasser40@example.com	US	retail	2025-09-07 03:54:06+00
41	Selin Visser	selin.visser41@example.com	TR	retail	2023-08-13 22:21:13+00
42	Mehmet Martin	mehmet.martin42@example.com	TR	retail	2023-06-26 14:22:49+00
43	Yusuf Hamdan	yusuf.hamdan43@example.com	AE	business	2023-08-06 00:00:09+00
44	Burak Kaya	burak.kaya44@example.com	GB	retail	2025-07-08 04:42:42+00
45	Emre Darwish	emre.darwish45@example.com	FR	retail	2024-11-09 07:47:20+00
46	Tariq Smith	tariq.smith46@example.com	TR	retail	2025-02-28 09:44:43+00
47	Noah Evans	noah.evans47@example.com	NL	retail	2025-01-26 06:28:48+00
48	Nour Hughes	nour.hughes48@example.com	US	premium	2023-03-19 14:08:29+00
49	Grace Dubois	grace.dubois49@example.com	FR	retail	2023-05-25 17:43:25+00
50	Grace Evans	grace.evans50@example.com	TR	premium	2023-06-09 10:04:06+00
51	Zeynep Walker	zeynep.walker51@example.com	NL	retail	2024-05-05 13:27:44+00
52	Léa Aydın	lea.aydin52@example.com	TR	retail	2024-03-25 18:32:16+00
53	James Clarke	james.clarke53@example.com	TR	premium	2025-01-31 12:19:52+00
54	Lukas Dubois	lukas.dubois54@example.com	DE	retail	2024-07-18 01:30:19+00
55	Clara Smith	clara.smith55@example.com	DE	retail	2024-05-08 20:42:26+00
56	Lucía Mansour	lucia.mansour56@example.com	DE	retail	2023-06-15 02:36:16+00
57	Hugo Laurent	hugo.laurent57@example.com	AE	retail	2024-07-16 00:38:03+00
58	Burak Demir	burak.demir58@example.com	US	business	2023-04-17 19:02:52+00
59	Fatima Darwish	fatima.darwish59@example.com	FR	retail	2024-12-17 11:04:16+00
60	Sara Weber	sara.weber60@example.com	TR	retail	2025-11-01 17:51:45+00
61	Yara Dubois	yara.dubois61@example.com	TR	retail	2025-03-18 16:29:19+00
62	Hugo Arslan	hugo.arslan62@example.com	GB	premium	2023-06-25 01:27:46+00
63	Felix Bakker	felix.bakker63@example.com	DE	premium	2025-02-03 16:47:25+00
64	Hugo Aydın	hugo.aydin64@example.com	TR	retail	2023-09-09 00:58:37+00
65	Pablo Arslan	pablo.arslan65@example.com	DE	retail	2024-08-24 19:08:54+00
66	Yusuf Rossi	yusuf.rossi66@example.com	TR	retail	2026-02-24 14:07:26+00
67	Lucía Rossi	lucia.rossi67@example.com	AE	retail	2023-04-30 14:51:08+00
68	Emre Schmidt	emre.schmidt68@example.com	AE	retail	2023-10-06 18:10:04+00
69	Omar Romero	omar.romero69@example.com	DE	retail	2025-11-23 17:20:14+00
70	Olivia Dubois	olivia.dubois70@example.com	TR	retail	2025-05-27 20:05:50+00
71	Nour Hamdan	nour.hamdan71@example.com	DE	retail	2024-12-03 22:50:57+00
72	James Hamdan	james.hamdan72@example.com	FR	retail	2025-01-27 01:50:46+00
73	Elif Hughes	elif.hughes73@example.com	FR	premium	2023-12-17 23:00:54+00
74	Omar Smith	omar.smith74@example.com	US	retail	2024-04-05 23:36:49+00
75	Sara Khalil	sara.khalil75@example.com	US	premium	2024-06-16 21:42:47+00
76	Pablo de Vries	pablo.devries76@example.com	US	retail	2024-04-20 11:42:36+00
77	Yara Schmidt	yara.schmidt77@example.com	AE	business	2026-02-19 19:42:10+00
78	Can Smith	can.smith78@example.com	DE	business	2023-12-21 07:33:17+00
79	Léa Öztürk	lea.ozturk79@example.com	TR	retail	2025-02-04 22:40:47+00
80	Layla Evans	layla.evans80@example.com	NL	premium	2024-09-02 12:30:58+00
81	Emre Evans	emre.evans81@example.com	NL	retail	2024-10-12 09:04:10+00
82	Ayşe Kaya	ayse.kaya82@example.com	DE	retail	2025-02-27 00:03:06+00
83	Yusuf Schmidt	yusuf.schmidt83@example.com	DE	retail	2023-09-24 16:02:23+00
84	Elif Şahin	elif.sahin84@example.com	GB	retail	2025-02-14 22:58:14+00
85	Lucía Johnson	lucia.johnson85@example.com	TR	retail	2023-06-12 00:21:40+00
86	Noah Clarke	noah.clarke86@example.com	GB	retail	2024-08-24 09:33:10+00
87	Nour Smith	nour.smith87@example.com	NL	retail	2025-07-26 05:11:29+00
88	Daan Kaya	daan.kaya88@example.com	TR	retail	2024-10-06 05:09:50+00
89	Amelia Müller	amelia.muller89@example.com	TR	retail	2024-01-29 17:04:52+00
90	Sophie Khalil	sophie.khalil90@example.com	FR	retail	2023-04-26 09:51:48+00
91	Tariq Bakker	tariq.bakker91@example.com	US	business	2025-07-16 01:50:04+00
92	Ayşe Yılmaz	ayse.yilmaz92@example.com	DE	retail	2025-10-04 20:01:47+00
93	Mehmet Taylor	mehmet.taylor93@example.com	TR	premium	2025-01-23 06:41:25+00
94	Can Laurent	can.laurent94@example.com	US	premium	2024-04-02 16:31:24+00
95	Grace Yılmaz	grace.yilmaz95@example.com	GB	retail	2026-01-12 17:35:49+00
96	Felix Mansour	felix.mansour96@example.com	DE	retail	2025-01-26 06:58:04+00
97	Can Hughes	can.hughes97@example.com	TR	premium	2024-02-29 03:32:56+00
98	Burak Bakker	burak.bakker98@example.com	GB	retail	2023-10-08 11:16:47+00
99	Daan Yılmaz	daan.yilmaz99@example.com	FR	retail	2025-08-03 17:47:28+00
100	Emma Smith	emma.smith100@example.com	US	retail	2023-05-10 23:04:04+00
101	Léa Visser	lea.visser101@example.com	GB	retail	2024-08-09 08:35:15+00
102	Elif Mansour	elif.mansour102@example.com	DE	retail	2025-04-22 21:04:12+00
103	Clara Hamdan	clara.hamdan103@example.com	NL	retail	2023-08-17 06:33:19+00
104	Léa Barakat	lea.barakat104@example.com	GB	retail	2023-08-30 01:28:14+00
105	Burak Weber	burak.weber105@example.com	TR	premium	2023-12-19 11:23:38+00
106	Can García	can.garcia106@example.com	GB	retail	2025-05-10 18:19:43+00
107	Sophie Demir	sophie.demir107@example.com	GB	retail	2024-10-20 09:58:21+00
108	Lucía Hughes	lucia.hughes108@example.com	FR	premium	2026-03-06 08:32:35+00
109	Sophie Novak	sophie.novak109@example.com	TR	retail	2024-01-16 03:52:24+00
110	Layla Bakker	layla.bakker110@example.com	NL	premium	2023-06-05 01:57:19+00
111	Emre Saleh	emre.saleh111@example.com	AE	retail	2025-09-05 04:04:46+00
112	Rami Novak	rami.novak112@example.com	DE	business	2025-08-14 23:51:31+00
113	Mehmet Schmidt	mehmet.schmidt113@example.com	TR	premium	2023-05-31 04:29:39+00
114	Mehmet Jansen	mehmet.jansen114@example.com	TR	business	2025-04-06 21:27:21+00
115	Huda Öztürk	huda.ozturk115@example.com	TR	retail	2024-12-28 00:33:42+00
116	Omar Barakat	omar.barakat116@example.com	GB	retail	2024-09-22 10:12:38+00
117	Zeynep Kaya	zeynep.kaya117@example.com	NL	retail	2023-04-20 08:20:10+00
118	Sara Bakker	sara.bakker118@example.com	DE	retail	2025-02-14 00:26:27+00
119	Rami Martin	rami.martin119@example.com	AE	retail	2024-10-28 01:16:01+00
120	Hugo Fischer	hugo.fischer120@example.com	US	premium	2023-01-09 19:52:24+00
121	Grace Clarke	grace.clarke121@example.com	TR	retail	2024-11-04 22:03:31+00
122	Can Fischer	can.fischer122@example.com	TR	retail	2023-05-04 09:23:43+00
123	Olivia Martin	olivia.martin123@example.com	NL	retail	2025-01-20 16:07:35+00
124	Lukas Romero	lukas.romero124@example.com	TR	retail	2023-11-27 23:20:04+00
125	Isla Brown	isla.brown125@example.com	GB	premium	2023-03-03 13:32:58+00
126	Huda Smith	huda.smith126@example.com	GB	retail	2025-05-29 20:59:50+00
127	Isla Haddad	isla.haddad127@example.com	TR	retail	2024-12-07 19:23:17+00
128	Layla Novak	layla.novak128@example.com	TR	retail	2023-04-29 14:23:13+00
129	Ethan Barakat	ethan.barakat129@example.com	FR	business	2025-04-05 17:06:22+00
130	James Romero	james.romero130@example.com	TR	retail	2024-01-31 10:27:55+00
131	James Fischer	james.fischer131@example.com	US	business	2025-10-19 00:29:12+00
132	Tariq Dubois	tariq.dubois132@example.com	TR	premium	2023-02-21 01:09:27+00
133	Zeynep Şahin	zeynep.sahin133@example.com	AE	retail	2023-04-18 12:33:04+00
134	Amelia Hughes	amelia.hughes134@example.com	GB	retail	2024-07-10 01:54:39+00
135	Daan Schmidt	daan.schmidt135@example.com	AE	retail	2026-01-04 20:16:07+00
136	Daniel Novak	daniel.novak136@example.com	FR	business	2024-05-31 00:49:44+00
137	Clara Johnson	clara.johnson137@example.com	GB	premium	2023-02-18 16:11:48+00
138	Pablo Weber	pablo.weber138@example.com	DE	premium	2024-06-20 05:16:05+00
139	Olivia Hamdan	olivia.hamdan139@example.com	AE	retail	2026-03-28 10:46:10+00
140	Selin Nasser	selin.nasser140@example.com	DE	premium	2024-01-01 16:42:38+00
141	Yara Martin	yara.martin141@example.com	AE	premium	2023-12-03 09:04:24+00
142	Mateo Brown	mateo.brown142@example.com	AE	premium	2025-11-17 23:55:25+00
143	Fatima Novak	fatima.novak143@example.com	TR	business	2023-12-05 09:58:08+00
144	Elif Clarke	elif.clarke144@example.com	TR	premium	2024-02-20 05:26:32+00
145	Pablo Çelik	pablo.celik145@example.com	DE	retail	2026-03-05 11:25:09+00
146	Nour Walker	nour.walker146@example.com	TR	retail	2023-11-11 14:10:19+00
147	Ethan García	ethan.garcia147@example.com	GB	retail	2025-04-24 12:37:41+00
148	Khaled Şahin	khaled.sahin148@example.com	GB	retail	2025-05-19 19:11:05+00
149	Elif Aydın	elif.aydin149@example.com	NL	business	2025-10-29 20:38:39+00
150	Huda Demir	huda.demir150@example.com	US	retail	2023-08-15 23:47:19+00
151	Ethan Hughes	ethan.hughes151@example.com	US	retail	2024-04-05 09:22:10+00
152	Emma Aydın	emma.aydin152@example.com	US	retail	2024-06-02 10:49:19+00
153	Mateo Darwish	mateo.darwish153@example.com	TR	retail	2025-12-18 06:28:25+00
154	Mateo Şahin	mateo.sahin154@example.com	TR	retail	2025-07-26 02:41:25+00
155	Yara Smith	yara.smith155@example.com	TR	retail	2023-04-27 05:37:44+00
156	Ethan Jansen	ethan.jansen156@example.com	DE	retail	2023-07-01 22:00:49+00
157	Lukas Arslan	lukas.arslan157@example.com	TR	retail	2025-09-23 06:56:25+00
158	Layla Haddad	layla.haddad158@example.com	TR	retail	2023-10-13 12:23:41+00
159	Pablo Kaya	pablo.kaya159@example.com	FR	retail	2026-02-06 01:45:01+00
160	Can Schmidt	can.schmidt160@example.com	US	premium	2024-04-17 16:02:03+00
161	Emre Kaya	emre.kaya161@example.com	TR	retail	2024-01-20 15:29:00+00
162	Burak Bernard	burak.bernard162@example.com	AE	retail	2025-05-09 04:17:55+00
163	Can Nasser	can.nasser163@example.com	NL	premium	2024-11-10 21:20:02+00
164	Daan Bernard	daan.bernard164@example.com	US	retail	2024-04-27 23:31:20+00
165	Burak Çelik	burak.celik165@example.com	FR	premium	2024-04-08 19:02:12+00
166	Burak Rossi	burak.rossi166@example.com	TR	retail	2023-11-25 11:57:51+00
167	Jonas Rossi	jonas.rossi167@example.com	DE	retail	2025-01-04 07:28:35+00
168	Pablo Fischer	pablo.fischer168@example.com	US	retail	2023-01-25 19:51:11+00
169	Fatima Clarke	fatima.clarke169@example.com	GB	retail	2023-06-12 01:43:42+00
170	Daniel Nasser	daniel.nasser170@example.com	AE	retail	2023-11-27 15:40:17+00
171	Hugo Yılmaz	hugo.yilmaz171@example.com	TR	retail	2024-11-06 22:25:55+00
172	Nour Brown	nour.brown172@example.com	TR	retail	2024-04-11 04:52:25+00
173	Léa Şahin	lea.sahin173@example.com	TR	retail	2024-07-05 08:05:42+00
174	Hugo Kaya	hugo.kaya174@example.com	TR	retail	2024-03-08 17:09:07+00
175	Rami Weber	rami.weber175@example.com	TR	retail	2024-07-14 13:29:46+00
176	Amelia Mansour	amelia.mansour176@example.com	DE	retail	2025-10-31 18:50:23+00
177	Omar Aydın	omar.aydin177@example.com	GB	retail	2023-06-19 06:13:23+00
178	Pablo Romero	pablo.romero178@example.com	NL	premium	2025-03-13 17:10:08+00
179	Fatima Aydın	fatima.aydin179@example.com	DE	retail	2023-11-25 23:56:04+00
180	Daniel Jansen	daniel.jansen180@example.com	US	retail	2025-10-04 06:25:22+00
181	Khaled Evans	khaled.evans181@example.com	US	business	2026-01-21 22:50:31+00
182	Lucía Demir	lucia.demir182@example.com	GB	retail	2025-12-11 16:45:58+00
183	Mehmet Novak	mehmet.novak183@example.com	TR	retail	2024-06-18 09:04:40+00
184	Yusuf Bakker	yusuf.bakker184@example.com	US	retail	2025-05-19 00:37:22+00
185	Yusuf Yılmaz	yusuf.yilmaz185@example.com	US	retail	2025-06-26 02:25:18+00
186	Can Hamdan	can.hamdan186@example.com	US	retail	2023-03-02 09:20:42+00
187	Lukas Walker	lukas.walker187@example.com	AE	retail	2023-07-28 15:28:31+00
188	Khaled Visser	khaled.visser188@example.com	FR	retail	2025-03-01 19:06:50+00
189	Burak Khalil	burak.khalil189@example.com	US	retail	2025-02-10 16:11:20+00
190	Lucía Smith	lucia.smith190@example.com	AE	retail	2024-01-07 06:33:45+00
191	Sophie Brown	sophie.brown191@example.com	US	retail	2024-04-29 15:45:29+00
192	Daniel Yılmaz	daniel.yilmaz192@example.com	GB	premium	2023-03-16 08:28:47+00
193	Huda Aydın	huda.aydin193@example.com	AE	retail	2024-08-21 11:02:08+00
194	Huda Visser	huda.visser194@example.com	GB	retail	2025-08-05 02:38:17+00
195	Grace Şahin	grace.sahin195@example.com	GB	retail	2025-11-02 00:24:28+00
196	Grace Khalil	grace.khalil196@example.com	FR	retail	2024-05-27 13:41:48+00
197	James Müller	james.muller197@example.com	FR	retail	2023-12-18 04:55:34+00
198	Anna Evans	anna.evans198@example.com	GB	retail	2023-01-28 12:47:13+00
199	Khaled Mansour	khaled.mansour199@example.com	TR	retail	2024-11-05 20:08:36+00
200	Omar Hughes	omar.hughes200@example.com	AE	retail	2025-06-29 00:35:33+00
201	Lukas Martin	lukas.martin201@example.com	FR	retail	2026-03-12 12:54:31+00
202	Felix Öztürk	felix.ozturk202@example.com	AE	retail	2025-09-08 15:25:40+00
203	Ayşe Romero	ayse.romero203@example.com	DE	retail	2024-07-15 06:55:30+00
204	Felix Haddad	felix.haddad204@example.com	TR	retail	2023-08-25 07:44:31+00
205	Tariq Müller	tariq.muller205@example.com	TR	retail	2023-07-06 09:04:10+00
206	Pablo Jansen	pablo.jansen206@example.com	GB	premium	2024-04-16 03:10:21+00
207	Rami Smith	rami.smith207@example.com	US	premium	2025-03-06 23:45:09+00
208	Grace Schmidt	grace.schmidt208@example.com	DE	retail	2026-01-26 21:20:03+00
209	Clara Dubois	clara.dubois209@example.com	FR	retail	2025-02-28 22:44:27+00
210	Nour Dubois	nour.dubois210@example.com	TR	retail	2024-07-14 19:02:52+00
211	Burak Dubois	burak.dubois211@example.com	DE	retail	2023-08-31 06:13:14+00
212	Anna Haddad	anna.haddad212@example.com	GB	premium	2024-02-19 00:57:23+00
213	Grace Saleh	grace.saleh213@example.com	FR	retail	2025-02-10 19:21:02+00
214	Elif García	elif.garcia214@example.com	US	business	2024-02-05 18:14:49+00
215	Pablo Müller	pablo.muller215@example.com	GB	retail	2023-12-22 08:45:30+00
216	Grace Hamdan	grace.hamdan216@example.com	DE	business	2024-09-06 17:23:49+00
217	Olivia Evans	olivia.evans217@example.com	DE	business	2023-06-11 17:38:35+00
218	Jonas Yılmaz	jonas.yilmaz218@example.com	DE	retail	2025-01-13 10:14:38+00
219	Tariq Barakat	tariq.barakat219@example.com	NL	premium	2025-01-07 21:04:45+00
220	Hugo Barakat	hugo.barakat220@example.com	US	retail	2026-02-17 03:45:42+00
221	Can Clarke	can.clarke221@example.com	TR	retail	2025-10-23 23:42:30+00
222	Isla Fischer	isla.fischer222@example.com	TR	retail	2023-08-14 09:55:43+00
223	Rami Hamdan	rami.hamdan223@example.com	DE	premium	2025-01-23 06:14:17+00
224	Tariq Nasser	tariq.nasser224@example.com	DE	retail	2024-06-27 07:42:40+00
225	Sophie Clarke	sophie.clarke225@example.com	GB	retail	2025-01-05 01:02:59+00
226	Can Bernard	can.bernard226@example.com	AE	retail	2026-02-12 08:53:41+00
227	Nour Bernard	nour.bernard227@example.com	DE	retail	2023-07-07 22:04:27+00
228	Noah de Vries	noah.devries228@example.com	NL	premium	2024-05-03 01:44:27+00
229	Amelia Johnson	amelia.johnson229@example.com	TR	retail	2023-09-25 03:09:47+00
230	Pablo Laurent	pablo.laurent230@example.com	NL	premium	2024-02-26 11:42:21+00
231	Amelia Saleh	amelia.saleh231@example.com	TR	retail	2024-03-18 08:11:32+00
232	Mehmet Yılmaz	mehmet.yilmaz232@example.com	US	business	2023-10-13 03:02:11+00
233	James Walker	james.walker233@example.com	TR	retail	2026-03-18 18:37:26+00
234	Amelia Hamdan	amelia.hamdan234@example.com	FR	premium	2025-12-17 09:48:06+00
235	Felix Schmidt	felix.schmidt235@example.com	TR	retail	2024-08-02 15:05:22+00
236	Jonas Barakat	jonas.barakat236@example.com	US	premium	2023-02-23 15:10:46+00
237	Omar Schmidt	omar.schmidt237@example.com	TR	retail	2024-01-26 09:10:04+00
238	Burak Şahin	burak.sahin238@example.com	TR	retail	2026-02-01 19:45:11+00
239	Layla Arslan	layla.arslan239@example.com	DE	retail	2026-02-13 11:28:23+00
240	Mehmet Arslan	mehmet.arslan240@example.com	TR	business	2025-02-22 15:03:26+00
241	Olivia Romero	olivia.romero241@example.com	GB	retail	2024-09-09 05:51:38+00
242	Burak Yılmaz	burak.yilmaz242@example.com	TR	retail	2024-12-24 00:24:33+00
243	Sara Clarke	sara.clarke243@example.com	AE	retail	2025-08-17 05:36:22+00
244	Omar Khalil	omar.khalil244@example.com	US	retail	2023-03-26 07:12:10+00
245	Selin Saleh	selin.saleh245@example.com	GB	business	2024-08-16 01:26:01+00
246	James García	james.garcia246@example.com	US	retail	2025-07-22 00:13:37+00
247	Lukas Laurent	lukas.laurent247@example.com	FR	retail	2025-05-01 16:17:42+00
248	Layla Khalil	layla.khalil248@example.com	FR	premium	2023-03-01 13:29:16+00
249	Elif Müller	elif.muller249@example.com	AE	retail	2025-01-26 21:50:15+00
250	Ayşe Laurent	ayse.laurent250@example.com	TR	retail	2025-12-18 02:11:20+00
251	Yara Öztürk	yara.ozturk251@example.com	TR	retail	2023-02-07 08:08:02+00
252	Layla Yılmaz	layla.yilmaz252@example.com	DE	retail	2025-01-23 06:26:09+00
253	Selin Romero	selin.romero253@example.com	TR	premium	2025-05-26 15:28:54+00
254	Anna Aydın	anna.aydin254@example.com	TR	business	2024-01-31 12:45:18+00
255	Mehmet Khalil	mehmet.khalil255@example.com	GB	retail	2025-10-18 13:52:14+00
256	Yusuf Aydın	yusuf.aydin256@example.com	GB	retail	2025-12-02 00:04:15+00
257	Fatima Evans	fatima.evans257@example.com	US	business	2024-08-02 06:22:10+00
258	Selin Darwish	selin.darwish258@example.com	TR	retail	2026-01-07 02:29:35+00
259	Omar Mansour	omar.mansour259@example.com	TR	premium	2023-05-29 13:18:50+00
260	Selin Rossi	selin.rossi260@example.com	GB	retail	2023-07-13 18:17:39+00
261	Burak de Vries	burak.devries261@example.com	GB	retail	2025-02-19 17:48:14+00
262	Emre Clarke	emre.clarke262@example.com	DE	business	2026-03-10 05:07:45+00
263	Léa Mansour	lea.mansour263@example.com	GB	retail	2024-02-07 20:09:30+00
264	Isla Taylor	isla.taylor264@example.com	US	business	2023-10-08 03:54:35+00
265	Anna Öztürk	anna.ozturk265@example.com	NL	premium	2026-02-16 14:07:35+00
266	Olivia Clarke	olivia.clarke266@example.com	TR	retail	2025-08-23 22:36:47+00
267	Amelia Jansen	amelia.jansen267@example.com	AE	premium	2023-02-12 09:13:29+00
268	Khaled de Vries	khaled.devries268@example.com	FR	retail	2023-09-02 01:49:57+00
269	Jonas Nasser	jonas.nasser269@example.com	GB	retail	2025-02-16 13:08:13+00
270	Grace Hughes	grace.hughes270@example.com	GB	premium	2025-03-09 17:38:19+00
271	Yusuf Clarke	yusuf.clarke271@example.com	DE	retail	2024-10-26 16:49:40+00
272	Emre Visser	emre.visser272@example.com	DE	retail	2024-01-22 19:42:08+00
273	Isla Bernard	isla.bernard273@example.com	FR	premium	2025-11-02 22:53:28+00
274	Anna García	anna.garcia274@example.com	TR	premium	2024-04-19 17:00:41+00
275	Huda Şahin	huda.sahin275@example.com	TR	retail	2025-05-09 23:36:17+00
276	Mateo García	mateo.garcia276@example.com	GB	premium	2024-07-08 23:47:32+00
277	Léa García	lea.garcia277@example.com	US	retail	2024-09-20 22:33:56+00
278	Isla Romero	isla.romero278@example.com	GB	retail	2023-01-16 21:43:48+00
279	Can Kaya	can.kaya279@example.com	NL	premium	2024-12-29 21:14:42+00
280	Lucía Clarke	lucia.clarke280@example.com	GB	business	2024-01-15 00:09:22+00
281	Amelia García	amelia.garcia281@example.com	US	retail	2025-12-04 15:15:54+00
282	Sophie Saleh	sophie.saleh282@example.com	FR	retail	2025-01-03 12:57:33+00
283	Mehmet de Vries	mehmet.devries283@example.com	US	retail	2024-08-08 17:23:33+00
284	James Taylor	james.taylor284@example.com	GB	premium	2024-03-21 10:34:51+00
285	Mehmet Dubois	mehmet.dubois285@example.com	FR	premium	2023-06-16 08:33:18+00
286	Anna Çelik	anna.celik286@example.com	NL	premium	2024-04-11 13:59:27+00
287	Daniel Aydın	daniel.aydin287@example.com	US	retail	2023-06-22 23:01:38+00
288	Mehmet Saleh	mehmet.saleh288@example.com	NL	retail	2025-05-18 04:39:56+00
289	Ayşe Dubois	ayse.dubois289@example.com	TR	retail	2026-03-09 06:26:18+00
290	Felix Barakat	felix.barakat290@example.com	AE	retail	2025-07-04 19:02:01+00
291	Mehmet Çelik	mehmet.celik291@example.com	TR	retail	2024-06-03 14:51:12+00
292	Nour Khalil	nour.khalil292@example.com	FR	business	2026-01-23 22:29:16+00
293	Selin Schmidt	selin.schmidt293@example.com	NL	retail	2023-01-08 02:59:34+00
294	Felix Arslan	felix.arslan294@example.com	TR	retail	2026-03-30 01:51:48+00
295	Omar Evans	omar.evans295@example.com	AE	retail	2025-11-24 15:27:50+00
296	Daan Hughes	daan.hughes296@example.com	DE	retail	2025-05-13 04:08:32+00
297	Layla Rossi	layla.rossi297@example.com	AE	retail	2023-12-15 16:53:42+00
298	Nour Johnson	nour.johnson298@example.com	AE	premium	2026-02-14 04:18:08+00
299	Layla Bernard	layla.bernard299@example.com	AE	retail	2024-12-08 11:24:41+00
300	Clara Hughes	clara.hughes300@example.com	TR	retail	2024-07-23 21:00:45+00
301	Ethan Visser	ethan.visser301@example.com	US	retail	2023-12-28 12:29:57+00
302	Sara Kaya	sara.kaya302@example.com	US	retail	2023-11-11 09:44:37+00
303	Sophie Smith	sophie.smith303@example.com	TR	premium	2023-03-11 18:15:48+00
304	Felix Novak	felix.novak304@example.com	TR	premium	2025-05-16 20:38:21+00
305	Selin de Vries	selin.devries305@example.com	TR	premium	2024-06-29 02:52:53+00
306	Olivia Brown	olivia.brown306@example.com	TR	retail	2023-07-04 21:35:20+00
307	Sara Taylor	sara.taylor307@example.com	US	premium	2023-04-14 20:41:09+00
308	Daniel Dubois	daniel.dubois308@example.com	TR	retail	2024-02-19 18:44:42+00
309	Ayşe Johnson	ayse.johnson309@example.com	GB	premium	2024-05-16 09:52:32+00
310	Omar de Vries	omar.devries310@example.com	DE	business	2023-08-22 17:05:09+00
311	Daniel Schmidt	daniel.schmidt311@example.com	GB	retail	2024-03-14 18:04:27+00
312	Nour Visser	nour.visser312@example.com	US	retail	2025-06-30 01:15:10+00
313	Mateo Hughes	mateo.hughes313@example.com	TR	premium	2023-11-27 21:17:26+00
314	Yara Kaya	yara.kaya314@example.com	TR	retail	2025-08-26 16:45:21+00
315	Ayşe Clarke	ayse.clarke315@example.com	US	retail	2025-02-02 07:22:38+00
316	Amelia Kaya	amelia.kaya316@example.com	US	premium	2023-02-23 11:52:40+00
317	Yusuf Bernard	yusuf.bernard317@example.com	GB	premium	2024-11-25 11:58:02+00
318	Felix Visser	felix.visser318@example.com	AE	retail	2026-01-20 09:28:26+00
319	Jonas Visser	jonas.visser319@example.com	TR	business	2024-08-09 21:19:50+00
320	Fatima Barakat	fatima.barakat320@example.com	US	premium	2024-07-04 14:47:53+00
321	Isla Hughes	isla.hughes321@example.com	AE	retail	2025-01-17 08:43:16+00
322	Hugo Khalil	hugo.khalil322@example.com	US	retail	2025-05-08 15:10:16+00
323	Emre Arslan	emre.arslan323@example.com	FR	business	2025-11-03 10:28:56+00
324	Clara Arslan	clara.arslan324@example.com	AE	retail	2024-09-27 01:50:10+00
325	Sara Aydın	sara.aydin325@example.com	TR	retail	2025-07-30 01:21:24+00
326	Lucía Nasser	lucia.nasser326@example.com	FR	retail	2024-02-28 06:13:00+00
327	Ethan Bernard	ethan.bernard327@example.com	DE	retail	2024-09-02 17:34:10+00
328	Lukas Bakker	lukas.bakker328@example.com	TR	retail	2026-03-23 02:51:40+00
329	James Demir	james.demir329@example.com	AE	retail	2025-06-16 12:33:56+00
330	Elif Visser	elif.visser330@example.com	GB	retail	2025-10-07 09:31:50+00
331	Fatima Saleh	fatima.saleh331@example.com	AE	retail	2025-12-15 08:40:36+00
332	Lukas Weber	lukas.weber332@example.com	TR	retail	2026-03-23 04:54:04+00
333	Daan Martin	daan.martin333@example.com	US	premium	2025-10-06 04:20:46+00
334	Isla Visser	isla.visser334@example.com	TR	retail	2023-03-04 06:46:19+00
335	Pablo Novak	pablo.novak335@example.com	GB	retail	2023-04-08 05:21:25+00
336	Noah Brown	noah.brown336@example.com	TR	retail	2023-02-16 15:45:47+00
337	Nour Taylor	nour.taylor337@example.com	TR	retail	2025-05-06 21:55:00+00
338	Can Mansour	can.mansour338@example.com	FR	retail	2023-07-18 07:29:22+00
339	Daniel Martin	daniel.martin339@example.com	DE	retail	2024-08-11 23:00:07+00
340	Daniel Haddad	daniel.haddad340@example.com	DE	premium	2026-02-21 12:29:57+00
341	Grace Johnson	grace.johnson341@example.com	US	premium	2025-02-11 04:05:37+00
342	Elif Evans	elif.evans342@example.com	TR	retail	2026-03-25 12:12:56+00
343	James Şahin	james.sahin343@example.com	TR	retail	2024-11-17 22:41:41+00
344	Zeynep Smith	zeynep.smith344@example.com	US	retail	2024-10-02 21:20:26+00
345	Daan Hamdan	daan.hamdan345@example.com	NL	retail	2023-07-02 11:02:53+00
346	Tariq Şahin	tariq.sahin346@example.com	TR	retail	2025-03-09 07:09:07+00
347	Lukas Schmidt	lukas.schmidt347@example.com	TR	premium	2024-08-06 20:38:22+00
348	Ayşe Hamdan	ayse.hamdan348@example.com	TR	retail	2024-09-07 09:47:15+00
349	Burak Müller	burak.muller349@example.com	NL	retail	2024-12-23 07:28:25+00
350	Ethan Brown	ethan.brown350@example.com	DE	retail	2025-02-08 02:47:10+00
351	Daniel Kaya	daniel.kaya351@example.com	DE	retail	2023-09-14 14:40:45+00
352	Zeynep de Vries	zeynep.devries352@example.com	TR	premium	2024-04-05 01:08:00+00
353	Layla Barakat	layla.barakat353@example.com	AE	premium	2024-04-05 03:45:58+00
354	Léa Çelik	lea.celik354@example.com	US	retail	2023-03-25 21:39:16+00
355	Mateo Johnson	mateo.johnson355@example.com	AE	retail	2025-07-21 18:00:56+00
356	Layla Hughes	layla.hughes356@example.com	AE	retail	2024-10-26 01:30:42+00
357	Elif Hamdan	elif.hamdan357@example.com	AE	retail	2023-12-04 14:43:01+00
358	Ethan Nasser	ethan.nasser358@example.com	FR	business	2023-01-01 10:43:42+00
359	Tariq Schmidt	tariq.schmidt359@example.com	DE	retail	2024-08-02 06:12:12+00
360	Elif Darwish	elif.darwish360@example.com	TR	premium	2023-04-13 20:25:11+00
361	Yusuf García	yusuf.garcia361@example.com	US	retail	2024-05-17 14:25:37+00
362	Daan Novak	daan.novak362@example.com	DE	retail	2025-10-30 15:53:52+00
363	Huda Hughes	huda.hughes363@example.com	GB	business	2025-04-28 08:18:41+00
364	Isla de Vries	isla.devries364@example.com	GB	retail	2023-09-08 03:13:52+00
365	Hugo Hamdan	hugo.hamdan365@example.com	GB	business	2025-11-10 08:53:38+00
366	Mehmet Öztürk	mehmet.ozturk366@example.com	TR	retail	2023-06-22 09:09:09+00
367	Ayşe Bernard	ayse.bernard367@example.com	AE	retail	2023-09-28 05:06:59+00
368	Huda Novak	huda.novak368@example.com	TR	retail	2025-10-26 23:21:59+00
369	Nour Çelik	nour.celik369@example.com	DE	retail	2023-09-12 15:41:09+00
370	Mehmet Johnson	mehmet.johnson370@example.com	US	retail	2026-01-04 04:02:01+00
371	Hugo Bakker	hugo.bakker371@example.com	TR	business	2025-06-15 20:07:05+00
372	Emma Brown	emma.brown372@example.com	AE	premium	2023-02-19 07:25:27+00
373	Amelia Brown	amelia.brown373@example.com	DE	retail	2023-12-30 13:07:37+00
374	Daan Visser	daan.visser374@example.com	US	retail	2025-06-09 10:57:21+00
375	Ethan Walker	ethan.walker375@example.com	AE	retail	2023-03-06 22:07:22+00
376	Huda Darwish	huda.darwish376@example.com	DE	retail	2025-11-18 13:19:52+00
377	Olivia Çelik	olivia.celik377@example.com	GB	retail	2023-01-16 22:05:48+00
378	Yara Walker	yara.walker378@example.com	FR	business	2025-01-15 00:38:46+00
379	Pablo Visser	pablo.visser379@example.com	AE	retail	2026-02-07 11:06:06+00
380	Fatima Demir	fatima.demir380@example.com	TR	retail	2024-02-23 12:51:43+00
381	Jonas Bakker	jonas.bakker381@example.com	AE	retail	2025-08-06 07:12:52+00
382	Fatima Şahin	fatima.sahin382@example.com	US	retail	2024-01-12 12:34:36+00
383	Pablo Taylor	pablo.taylor383@example.com	GB	retail	2025-12-02 02:26:32+00
384	Jonas Şahin	jonas.sahin384@example.com	TR	premium	2025-06-28 04:02:04+00
385	Khaled Rossi	khaled.rossi385@example.com	DE	retail	2025-02-07 16:28:32+00
386	Omar Müller	omar.muller386@example.com	AE	retail	2025-02-05 09:56:13+00
387	Omar Weber	omar.weber387@example.com	DE	retail	2024-12-30 08:11:28+00
388	Ayşe Öztürk	ayse.ozturk388@example.com	TR	premium	2024-12-19 10:42:35+00
389	Zeynep Yılmaz	zeynep.yilmaz389@example.com	TR	premium	2025-07-05 08:24:38+00
390	Can Novak	can.novak390@example.com	DE	premium	2024-12-25 07:39:33+00
391	James Çelik	james.celik391@example.com	TR	retail	2025-08-07 13:43:15+00
392	Khaled Hamdan	khaled.hamdan392@example.com	DE	retail	2024-12-22 14:17:25+00
393	Jonas Jansen	jonas.jansen393@example.com	TR	retail	2024-02-26 08:21:35+00
394	Olivia Müller	olivia.muller394@example.com	TR	business	2024-08-14 19:06:13+00
395	Emre Müller	emre.muller395@example.com	US	premium	2026-03-30 07:21:27+00
396	Yara Johnson	yara.johnson396@example.com	TR	premium	2025-10-29 03:49:52+00
397	Noah Çelik	noah.celik397@example.com	GB	premium	2025-03-23 20:11:20+00
398	Mateo Schmidt	mateo.schmidt398@example.com	TR	retail	2025-11-29 02:07:26+00
399	Yusuf Fischer	yusuf.fischer399@example.com	US	retail	2025-12-04 12:39:35+00
400	Zeynep Schmidt	zeynep.schmidt400@example.com	GB	retail	2023-09-05 14:16:46+00
\.

COPY finance.accounts (id, customer_id, currency, account_type, opened_at) FROM stdin;
1	1	TRY	current	2023-04-04 18:54:10+00
2	2	EUR	current	2023-10-04 19:54:34+00
3	3	EUR	current	2025-02-20 01:23:33+00
4	3	USD	current	2025-11-14 19:37:07+00
5	4	TRY	current	2025-05-05 15:28:39+00
6	4	USD	current	2025-10-15 01:55:03+00
7	5	TRY	current	2026-01-04 05:19:01+00
8	6	TRY	business	2023-07-19 19:15:11+00
9	7	EUR	current	2024-02-17 00:51:34+00
10	8	TRY	current	2023-12-02 17:21:40+00
11	9	USD	current	2023-08-10 09:41:19+00
12	9	USD	savings	2023-08-24 02:11:15+00
13	10	USD	business	2025-11-20 06:16:05+00
14	11	EUR	current	2023-05-16 00:50:34+00
15	11	USD	current	2023-10-08 01:46:18+00
16	12	USD	current	2023-07-29 04:50:50+00
17	12	EUR	current	2024-01-13 19:37:12+00
18	13	TRY	current	2023-05-04 06:19:05+00
19	13	TRY	savings	2023-08-27 03:17:32+00
20	14	EUR	current	2025-09-26 17:12:51+00
21	14	USD	current	2026-05-17 00:00:00+00
22	15	EUR	current	2025-11-02 00:48:20+00
23	15	USD	current	2026-05-17 00:00:00+00
24	16	TRY	current	2025-12-25 05:49:16+00
25	16	USD	current	2026-05-17 00:00:00+00
26	17	USD	business	2025-05-28 09:37:23+00
27	18	EUR	current	2024-05-19 13:20:36+00
28	19	USD	current	2023-01-11 05:37:28+00
29	20	EUR	current	2023-01-10 01:11:44+00
30	20	USD	current	2023-04-29 13:46:27+00
31	21	USD	current	2024-08-30 17:27:54+00
32	22	GBP	current	2023-04-16 20:14:53+00
33	23	EUR	current	2025-03-04 22:37:49+00
34	24	USD	current	2024-06-27 10:29:25+00
35	24	EUR	current	2024-07-21 07:14:41+00
36	25	USD	current	2025-10-09 08:07:27+00
37	25	USD	savings	2025-12-25 16:18:04+00
38	26	GBP	current	2023-11-10 12:19:47+00
39	26	USD	current	2023-11-14 18:12:43+00
40	27	USD	business	2026-02-25 02:26:41+00
41	27	EUR	current	2026-05-17 00:00:00+00
42	28	TRY	current	2024-04-29 00:04:29+00
43	28	USD	current	2024-11-09 18:52:05+00
44	29	TRY	current	2025-06-06 20:13:45+00
45	29	USD	current	2026-02-14 23:56:58+00
46	29	TRY	savings	2025-08-07 15:53:48+00
47	30	USD	current	2024-08-27 06:24:16+00
48	30	EUR	current	2025-01-30 23:51:34+00
49	31	USD	business	2024-02-17 18:09:08+00
50	31	USD	savings	2024-02-16 19:32:27+00
51	32	EUR	business	2023-07-08 17:48:38+00
52	33	EUR	current	2026-01-20 05:28:52+00
53	34	USD	business	2024-07-23 16:17:57+00
54	34	EUR	current	2024-08-02 10:58:13+00
55	35	EUR	current	2024-05-06 14:20:05+00
56	36	USD	current	2024-02-09 03:03:31+00
57	37	GBP	current	2025-01-24 11:17:04+00
58	38	GBP	current	2025-01-22 05:57:00+00
59	39	TRY	current	2024-04-06 18:46:33+00
60	40	USD	current	2025-09-09 10:34:39+00
61	41	TRY	current	2023-08-16 13:37:43+00
62	41	USD	current	2024-02-21 23:25:43+00
63	41	TRY	savings	2023-11-13 17:53:20+00
64	42	TRY	current	2023-06-29 05:59:59+00
65	43	USD	business	2023-08-06 06:54:39+00
66	43	EUR	current	2023-10-20 08:19:31+00
67	44	GBP	current	2025-07-10 03:37:27+00
68	45	EUR	current	2024-11-11 17:35:13+00
69	46	TRY	current	2025-03-01 13:55:59+00
70	47	EUR	current	2025-01-28 17:33:20+00
71	48	USD	current	2023-03-22 07:48:10+00
72	49	EUR	current	2023-05-28 10:59:28+00
73	50	TRY	current	2023-06-10 21:14:10+00
74	51	EUR	current	2024-05-06 00:08:28+00
75	52	TRY	current	2024-03-26 18:46:59+00
76	53	TRY	current	2025-02-03 01:56:08+00
77	54	EUR	current	2024-07-18 20:26:46+00
78	55	EUR	current	2024-05-08 22:17:27+00
79	56	EUR	current	2023-06-16 06:21:21+00
80	57	USD	current	2024-07-16 20:29:35+00
81	58	USD	business	2023-04-20 02:19:56+00
82	58	EUR	current	2023-07-24 18:27:46+00
83	59	EUR	current	2024-12-20 05:10:41+00
84	60	TRY	current	2025-11-03 21:22:08+00
85	61	TRY	current	2025-03-19 06:37:47+00
86	62	GBP	current	2023-06-26 15:00:10+00
87	62	GBP	savings	2023-10-02 11:35:10+00
88	63	EUR	current	2025-02-04 03:44:23+00
89	64	TRY	current	2023-09-11 11:21:28+00
90	64	USD	current	2023-11-12 03:12:02+00
91	65	EUR	current	2024-08-26 21:32:55+00
92	65	USD	current	2024-12-22 10:59:10+00
93	66	TRY	current	2026-02-24 17:16:15+00
94	67	USD	current	2023-05-01 07:34:06+00
95	67	EUR	current	2023-10-07 01:12:24+00
96	68	USD	current	2023-10-06 22:46:46+00
97	69	EUR	current	2025-11-26 12:51:19+00
98	69	USD	current	2026-05-17 00:00:00+00
99	70	TRY	current	2025-05-28 05:38:24+00
100	70	USD	current	2026-02-25 02:53:26+00
101	71	EUR	current	2024-12-05 13:28:32+00
102	71	EUR	savings	2024-12-13 02:12:22+00
103	72	EUR	current	2025-01-29 02:39:21+00
104	72	USD	current	2025-06-11 06:10:34+00
105	73	EUR	current	2023-12-20 19:11:52+00
106	73	USD	current	2024-05-19 09:34:50+00
107	74	USD	current	2024-04-06 10:10:12+00
108	74	EUR	current	2024-05-13 08:04:19+00
109	75	USD	current	2024-06-19 06:45:23+00
110	75	EUR	current	2025-02-27 17:42:12+00
111	76	USD	current	2024-04-21 04:17:49+00
112	77	USD	business	2026-02-19 20:25:16+00
113	77	USD	savings	2026-03-23 17:42:50+00
114	78	EUR	business	2023-12-22 00:08:12+00
115	79	TRY	current	2025-02-07 20:34:18+00
116	79	USD	current	2025-04-25 05:56:56+00
117	80	EUR	current	2024-09-02 18:29:15+00
118	80	EUR	savings	2024-11-19 10:04:39+00
119	81	EUR	current	2024-10-14 02:27:56+00
120	82	EUR	current	2025-03-01 19:47:34+00
121	83	EUR	current	2023-09-26 22:21:41+00
122	84	GBP	current	2025-02-16 00:21:39+00
123	85	TRY	current	2023-06-12 00:54:53+00
124	86	GBP	current	2024-08-24 20:23:42+00
125	86	USD	current	2025-05-22 01:47:53+00
126	87	EUR	current	2025-07-29 01:31:21+00
127	87	USD	current	2026-01-07 21:39:12+00
128	88	TRY	current	2024-10-08 10:07:55+00
129	88	USD	current	2025-02-21 05:33:17+00
130	89	TRY	current	2024-01-30 18:50:39+00
131	90	EUR	current	2023-04-29 05:36:28+00
132	91	USD	business	2025-07-18 05:56:26+00
133	92	EUR	current	2025-10-05 23:55:27+00
134	93	TRY	current	2025-01-26 00:40:05+00
135	94	USD	current	2024-04-05 09:32:39+00
136	95	GBP	current	2026-01-14 10:41:25+00
137	96	EUR	current	2025-01-29 00:46:50+00
138	97	TRY	current	2024-03-01 10:18:11+00
139	98	GBP	current	2023-10-10 10:54:38+00
140	99	EUR	current	2025-08-04 18:35:22+00
141	99	USD	current	2026-03-06 13:54:27+00
142	100	USD	current	2023-05-11 03:13:35+00
143	101	GBP	current	2024-08-10 02:48:50+00
144	101	USD	current	2025-04-16 01:09:31+00
145	102	EUR	current	2025-04-24 12:03:57+00
146	103	EUR	current	2023-08-19 13:14:22+00
147	103	USD	current	2024-04-29 10:38:29+00
148	104	GBP	current	2023-08-31 22:50:14+00
149	104	USD	current	2023-10-06 08:22:33+00
150	105	TRY	current	2023-12-20 11:13:52+00
151	105	USD	current	2024-06-28 16:00:30+00
152	106	GBP	current	2025-05-13 17:25:58+00
153	107	GBP	current	2024-10-20 15:39:12+00
154	107	USD	current	2025-08-12 22:13:38+00
155	108	EUR	current	2026-03-08 02:26:32+00
156	109	TRY	current	2024-01-16 22:59:00+00
157	110	EUR	current	2023-06-05 22:09:18+00
158	110	USD	current	2023-08-31 14:42:07+00
159	110	EUR	savings	2023-09-02 11:14:23+00
160	111	USD	current	2025-09-07 16:42:39+00
161	112	EUR	business	2025-08-17 21:56:43+00
162	112	USD	current	2025-09-28 05:00:19+00
163	113	TRY	current	2023-06-01 14:50:04+00
164	114	TRY	business	2025-04-08 03:09:31+00
165	114	TRY	savings	2025-04-16 04:27:20+00
166	115	TRY	current	2024-12-29 00:54:34+00
167	115	USD	current	2025-01-12 17:37:48+00
168	115	TRY	savings	2025-03-04 09:31:03+00
169	116	GBP	current	2024-09-23 18:05:54+00
170	116	USD	current	2025-02-09 19:00:45+00
171	117	EUR	current	2023-04-21 06:23:06+00
172	117	USD	current	2023-06-18 16:26:15+00
173	118	EUR	current	2025-02-16 07:41:09+00
174	119	USD	current	2024-10-30 09:49:23+00
175	120	USD	current	2023-01-11 22:36:29+00
176	121	TRY	current	2024-11-05 10:47:02+00
177	122	TRY	current	2023-05-06 12:59:55+00
178	123	EUR	current	2025-01-21 23:42:19+00
179	124	TRY	current	2023-11-30 12:36:33+00
180	124	USD	current	2023-12-24 05:00:20+00
181	125	GBP	current	2023-03-05 00:12:18+00
182	126	GBP	current	2025-05-30 10:37:31+00
183	126	USD	current	2025-08-09 02:07:07+00
184	126	GBP	savings	2025-08-11 20:54:53+00
185	127	TRY	current	2024-12-09 21:04:04+00
186	128	TRY	current	2023-05-01 12:27:28+00
187	128	USD	current	2023-06-08 00:10:14+00
188	129	EUR	business	2025-04-06 23:01:32+00
189	129	EUR	savings	2025-07-19 09:40:49+00
190	130	TRY	current	2024-02-01 01:48:49+00
191	131	USD	business	2025-10-20 00:52:33+00
192	131	EUR	current	2025-11-20 10:31:06+00
193	132	TRY	current	2023-02-23 08:14:41+00
194	133	USD	current	2023-04-18 22:55:47+00
195	133	EUR	current	2023-11-26 07:17:01+00
196	134	GBP	current	2024-07-12 15:12:27+00
197	135	USD	current	2026-01-07 09:59:30+00
198	136	EUR	business	2024-06-02 22:15:55+00
199	137	GBP	current	2023-02-19 06:08:44+00
200	137	USD	current	2023-09-28 11:05:57+00
201	137	GBP	savings	2023-06-03 11:11:09+00
202	138	EUR	current	2024-06-22 20:37:51+00
203	139	USD	current	2026-03-31 06:04:33+00
204	140	EUR	current	2024-01-02 19:39:59+00
205	141	USD	current	2023-12-06 08:08:38+00
206	142	USD	current	2025-11-20 14:40:07+00
207	143	TRY	business	2023-12-06 11:36:06+00
208	143	USD	current	2023-12-15 01:45:22+00
209	144	TRY	current	2024-02-23 02:36:24+00
210	144	USD	current	2024-06-17 22:44:03+00
211	144	TRY	savings	2024-05-31 18:08:52+00
212	145	EUR	current	2026-03-05 12:55:46+00
213	146	TRY	current	2023-11-12 04:04:24+00
214	146	USD	current	2024-03-09 03:45:19+00
215	147	GBP	current	2025-04-27 12:14:30+00
216	148	GBP	current	2025-05-21 14:29:33+00
217	149	EUR	business	2025-10-30 23:10:47+00
218	150	USD	current	2023-08-17 16:54:13+00
219	151	USD	current	2024-04-08 05:30:28+00
220	152	USD	current	2024-06-03 06:43:29+00
221	153	TRY	current	2025-12-19 22:15:31+00
222	154	TRY	current	2025-07-28 18:39:10+00
223	154	USD	current	2025-08-20 11:13:07+00
224	155	TRY	current	2023-04-28 10:01:33+00
225	156	EUR	current	2023-07-02 04:35:24+00
226	157	TRY	current	2025-09-23 20:05:52+00
227	157	USD	current	2025-12-07 10:39:53+00
228	158	TRY	current	2023-10-13 16:02:50+00
229	158	TRY	savings	2023-11-13 21:46:28+00
230	159	EUR	current	2026-02-06 07:10:35+00
231	159	USD	current	2026-05-17 00:00:00+00
232	160	USD	current	2024-04-19 14:41:06+00
233	161	TRY	current	2024-01-20 22:48:50+00
234	161	TRY	savings	2024-05-11 07:34:10+00
235	162	USD	current	2025-05-12 00:28:07+00
236	162	EUR	current	2026-01-13 13:35:33+00
237	163	EUR	current	2024-11-12 17:16:10+00
238	164	USD	current	2024-04-29 21:40:18+00
239	164	EUR	current	2024-12-01 10:17:26+00
240	165	EUR	current	2024-04-09 20:30:33+00
241	166	TRY	current	2023-11-28 03:35:52+00
242	166	USD	current	2024-02-12 10:52:15+00
243	167	EUR	current	2025-01-06 04:34:54+00
244	167	USD	current	2025-08-26 19:25:58+00
245	168	USD	current	2023-01-28 16:32:50+00
246	168	EUR	current	2023-11-21 01:47:18+00
247	169	GBP	current	2023-06-12 07:40:50+00
248	169	USD	current	2023-06-21 08:51:32+00
249	170	USD	current	2023-11-29 03:02:10+00
250	171	TRY	current	2024-11-07 01:41:17+00
251	171	USD	current	2025-03-26 18:58:17+00
252	171	TRY	savings	2024-11-18 07:08:19+00
253	172	TRY	current	2024-04-13 02:35:50+00
254	173	TRY	current	2024-07-05 13:33:01+00
255	173	USD	current	2025-02-16 18:50:41+00
256	174	TRY	current	2024-03-09 11:40:56+00
257	175	TRY	current	2024-07-17 00:24:25+00
258	175	USD	current	2025-01-28 14:26:03+00
259	176	EUR	current	2025-11-01 14:27:42+00
260	176	EUR	savings	2026-02-26 18:31:46+00
261	177	GBP	current	2023-06-20 09:42:17+00
262	177	GBP	savings	2023-08-10 08:11:16+00
263	178	EUR	current	2025-03-16 15:51:54+00
264	178	USD	current	2025-10-20 06:17:31+00
265	178	EUR	savings	2025-03-26 00:44:56+00
266	179	EUR	current	2023-11-27 22:56:08+00
267	179	USD	current	2024-02-10 00:13:18+00
268	180	USD	current	2025-10-05 08:01:05+00
269	181	USD	business	2026-01-22 19:04:03+00
270	181	EUR	current	2026-05-17 00:00:00+00
271	182	GBP	current	2025-12-13 06:40:10+00
272	182	USD	current	2026-05-17 00:00:00+00
273	183	TRY	current	2024-06-19 02:36:39+00
274	184	USD	current	2025-05-19 12:36:28+00
275	184	EUR	current	2025-11-25 13:08:44+00
276	185	USD	current	2025-06-28 07:00:36+00
277	185	EUR	current	2025-12-29 20:43:51+00
278	186	USD	current	2023-03-04 23:05:18+00
279	187	USD	current	2023-07-29 15:21:39+00
280	188	EUR	current	2025-03-03 15:32:56+00
281	188	EUR	savings	2025-06-14 14:47:18+00
282	189	USD	current	2025-02-10 22:05:06+00
283	190	USD	current	2024-01-10 05:05:44+00
284	191	USD	current	2024-05-02 08:09:06+00
285	192	GBP	current	2023-03-18 23:46:16+00
286	192	USD	current	2023-11-13 17:16:12+00
287	193	USD	current	2024-08-23 03:18:15+00
288	193	EUR	current	2024-10-23 02:48:04+00
289	194	GBP	current	2025-08-06 05:36:42+00
290	194	USD	current	2026-02-04 15:28:59+00
291	195	GBP	current	2025-11-02 16:45:42+00
292	195	USD	current	2025-12-05 04:12:15+00
293	196	EUR	current	2024-05-28 05:24:54+00
294	196	USD	current	2024-06-22 03:20:38+00
295	197	EUR	current	2023-12-18 09:38:55+00
296	198	GBP	current	2023-01-29 13:29:38+00
297	199	TRY	current	2024-11-07 16:44:32+00
298	200	USD	current	2025-06-30 07:23:32+00
299	201	EUR	current	2026-03-14 14:41:38+00
300	202	USD	current	2025-09-11 15:06:25+00
301	202	EUR	current	2025-10-08 05:18:26+00
302	203	EUR	current	2024-07-15 16:56:52+00
303	204	TRY	current	2023-08-25 19:51:43+00
304	204	USD	current	2024-03-03 12:38:30+00
305	205	TRY	current	2023-07-09 00:48:34+00
306	206	GBP	current	2024-04-18 14:18:12+00
307	206	USD	current	2024-08-26 11:31:09+00
308	207	USD	current	2025-03-09 01:01:38+00
309	208	EUR	current	2026-01-29 07:53:23+00
310	209	EUR	current	2025-03-03 07:16:31+00
311	209	USD	current	2025-03-26 06:39:55+00
312	210	TRY	current	2024-07-16 08:42:50+00
313	211	EUR	current	2023-08-31 10:25:44+00
314	211	USD	current	2023-12-15 23:41:14+00
315	212	GBP	current	2024-02-21 17:19:36+00
316	213	EUR	current	2025-02-13 12:33:57+00
317	214	USD	business	2024-02-06 05:58:22+00
318	215	GBP	current	2023-12-24 17:52:33+00
319	216	EUR	business	2024-09-06 23:39:23+00
320	216	USD	current	2024-12-09 20:23:28+00
321	217	EUR	business	2023-06-12 15:01:33+00
322	218	EUR	current	2025-01-14 03:34:27+00
323	219	EUR	current	2025-01-10 14:45:02+00
324	219	USD	current	2025-02-09 18:49:18+00
325	220	USD	current	2026-02-19 10:17:21+00
326	221	TRY	current	2025-10-25 15:23:04+00
327	222	TRY	current	2023-08-17 09:25:38+00
328	223	EUR	current	2025-01-25 20:08:24+00
329	224	EUR	current	2024-06-29 12:31:22+00
330	225	GBP	current	2025-01-08 01:02:45+00
331	225	USD	current	2025-01-17 07:25:45+00
332	226	USD	current	2026-02-13 18:46:48+00
333	227	EUR	current	2023-07-09 04:39:20+00
334	227	USD	current	2024-02-18 04:38:32+00
335	228	EUR	current	2024-05-04 10:17:38+00
336	229	TRY	current	2023-09-26 06:07:52+00
337	229	USD	current	2024-03-17 23:08:01+00
338	230	EUR	current	2024-02-27 18:19:10+00
339	231	TRY	current	2024-03-18 10:43:05+00
340	231	USD	current	2024-11-09 11:43:00+00
341	232	USD	business	2023-10-15 05:03:06+00
342	233	TRY	current	2026-03-19 11:00:02+00
343	233	USD	current	2026-05-17 00:00:00+00
344	234	EUR	current	2025-12-18 15:46:47+00
345	234	USD	current	2025-12-31 01:46:39+00
346	235	TRY	current	2024-08-04 02:51:36+00
347	235	TRY	savings	2024-08-11 01:09:24+00
348	236	USD	current	2023-02-23 16:10:07+00
349	237	TRY	current	2024-01-28 22:40:01+00
350	237	USD	current	2024-07-23 11:55:57+00
351	238	TRY	current	2026-02-03 16:58:41+00
352	238	USD	current	2026-05-17 00:00:00+00
353	238	TRY	savings	2026-04-21 16:40:09+00
354	239	EUR	current	2026-02-15 17:07:40+00
355	240	TRY	business	2025-02-23 20:41:53+00
356	241	GBP	current	2024-09-11 22:30:45+00
357	242	TRY	current	2024-12-24 12:42:30+00
358	243	USD	current	2025-08-18 01:19:09+00
359	244	USD	current	2023-03-26 07:54:58+00
360	244	EUR	current	2023-06-18 22:17:24+00
361	245	GBP	business	2024-08-18 07:19:15+00
362	246	USD	current	2025-07-22 11:01:21+00
363	246	EUR	current	2026-03-11 00:16:03+00
364	247	EUR	current	2025-05-01 22:37:40+00
365	248	EUR	current	2023-03-04 11:26:45+00
366	248	USD	current	2023-06-09 17:09:38+00
367	248	EUR	savings	2023-06-07 01:18:47+00
368	249	USD	current	2025-01-28 01:12:45+00
369	250	TRY	current	2025-12-19 05:08:41+00
370	251	TRY	current	2023-02-08 00:36:38+00
371	252	EUR	current	2025-01-25 05:45:35+00
372	253	TRY	current	2025-05-27 06:21:59+00
373	253	USD	current	2025-06-03 23:06:01+00
374	254	TRY	business	2024-02-01 12:01:09+00
375	254	USD	current	2024-03-08 10:08:30+00
376	255	GBP	current	2025-10-20 21:18:09+00
377	255	USD	current	2026-02-05 17:55:08+00
378	256	GBP	current	2025-12-02 06:23:07+00
379	257	USD	business	2024-08-03 02:40:49+00
380	258	TRY	current	2026-01-08 14:09:23+00
381	259	TRY	current	2023-05-31 13:56:30+00
382	260	GBP	current	2023-07-16 14:21:43+00
383	260	USD	current	2024-01-08 02:26:21+00
384	261	GBP	current	2025-02-20 08:00:51+00
385	262	EUR	business	2026-03-11 03:56:49+00
386	262	USD	current	2026-05-17 00:00:00+00
387	263	GBP	current	2024-02-09 01:40:05+00
388	264	USD	business	2023-10-10 04:40:55+00
389	264	USD	savings	2023-11-05 11:30:10+00
390	265	EUR	current	2026-02-16 21:52:14+00
391	266	TRY	current	2025-08-25 22:31:01+00
392	267	USD	current	2023-02-14 19:40:53+00
393	267	EUR	current	2023-05-20 03:19:55+00
394	268	EUR	current	2023-09-02 10:26:06+00
395	269	GBP	current	2025-02-19 09:56:54+00
396	270	GBP	current	2025-03-11 20:28:18+00
397	270	USD	current	2025-04-25 14:08:33+00
398	271	EUR	current	2024-10-27 11:12:07+00
399	272	EUR	current	2024-01-22 22:51:14+00
400	272	USD	current	2024-04-04 00:56:51+00
401	273	EUR	current	2025-11-03 20:56:26+00
402	274	TRY	current	2024-04-19 17:29:38+00
403	274	USD	current	2024-07-27 20:39:57+00
404	275	TRY	current	2025-05-10 14:21:38+00
405	275	USD	current	2025-09-02 11:42:58+00
406	276	GBP	current	2024-07-10 03:47:42+00
407	276	USD	current	2025-01-21 02:37:29+00
408	277	USD	current	2024-09-21 08:00:47+00
409	277	EUR	current	2025-01-23 12:13:49+00
410	278	GBP	current	2023-01-18 02:35:10+00
411	279	EUR	current	2024-12-31 11:00:13+00
412	280	GBP	business	2024-01-15 01:42:40+00
413	281	USD	current	2025-12-07 08:37:02+00
414	282	EUR	current	2025-01-03 13:24:04+00
415	282	EUR	savings	2025-02-14 15:19:00+00
416	283	USD	current	2024-08-10 13:28:19+00
417	284	GBP	current	2024-03-21 16:41:07+00
418	284	USD	current	2024-11-20 11:19:18+00
419	285	EUR	current	2023-06-17 18:46:37+00
420	286	EUR	current	2024-04-11 23:35:54+00
421	286	USD	current	2024-11-27 05:07:19+00
422	287	USD	current	2023-06-24 03:10:00+00
423	287	USD	savings	2023-08-03 20:53:12+00
424	288	EUR	current	2025-05-18 20:26:49+00
425	288	USD	current	2026-01-06 21:35:35+00
426	289	TRY	current	2026-03-12 03:10:48+00
427	289	USD	current	2026-05-17 00:00:00+00
428	290	USD	current	2025-07-07 05:37:44+00
429	290	EUR	current	2025-12-28 18:59:22+00
430	291	TRY	current	2024-06-05 14:56:35+00
431	292	EUR	business	2026-01-26 02:49:03+00
432	292	USD	current	2026-03-01 03:00:53+00
433	293	EUR	current	2023-01-09 07:46:11+00
434	294	TRY	current	2026-03-31 19:46:14+00
435	294	USD	current	2026-05-17 00:00:00+00
436	295	USD	current	2025-11-27 13:39:02+00
437	295	EUR	current	2026-01-12 06:06:04+00
438	296	EUR	current	2025-05-15 23:17:06+00
439	297	USD	current	2023-12-16 20:24:48+00
440	297	EUR	current	2024-08-02 15:57:15+00
441	298	USD	current	2026-02-16 21:47:36+00
442	299	USD	current	2024-12-10 15:26:58+00
443	299	EUR	current	2025-08-30 13:32:44+00
444	300	TRY	current	2024-07-23 21:37:31+00
445	301	USD	current	2023-12-30 10:09:06+00
446	302	USD	current	2023-11-14 04:57:50+00
447	303	TRY	current	2023-03-14 12:15:06+00
448	304	TRY	current	2025-05-18 12:08:05+00
449	305	TRY	current	2024-07-01 14:24:45+00
450	306	TRY	current	2023-07-06 12:08:40+00
451	306	USD	current	2023-09-22 09:06:40+00
452	307	USD	current	2023-04-16 07:20:41+00
453	308	TRY	current	2024-02-20 06:31:20+00
454	309	GBP	current	2024-05-16 10:06:50+00
455	310	EUR	business	2023-08-23 01:14:06+00
456	310	EUR	savings	2023-09-12 04:24:14+00
457	311	GBP	current	2024-03-15 15:34:48+00
458	312	USD	current	2025-07-01 03:19:24+00
459	313	TRY	current	2023-11-30 12:26:00+00
460	314	TRY	current	2025-08-27 04:39:51+00
461	315	USD	current	2025-02-03 01:30:33+00
462	316	USD	current	2023-02-24 12:21:57+00
463	317	GBP	current	2024-11-27 18:14:25+00
464	317	USD	current	2025-08-19 02:13:50+00
465	318	USD	current	2026-01-20 15:08:40+00
466	318	EUR	current	2026-05-17 00:00:00+00
467	319	TRY	business	2024-08-12 05:03:45+00
468	320	USD	current	2024-07-04 20:37:50+00
469	321	USD	current	2025-01-17 21:19:02+00
470	322	USD	current	2025-05-09 00:59:11+00
471	322	EUR	current	2025-08-19 16:24:14+00
472	323	EUR	business	2025-11-06 08:03:35+00
473	323	USD	current	2026-04-14 12:14:03+00
474	324	USD	current	2024-09-27 08:44:56+00
475	325	TRY	current	2025-07-31 04:51:48+00
476	326	EUR	current	2024-03-01 06:10:24+00
477	326	USD	current	2024-07-11 06:56:32+00
478	327	EUR	current	2024-09-03 22:12:29+00
479	328	TRY	current	2026-03-25 11:27:22+00
480	328	USD	current	2026-05-17 00:00:00+00
481	329	USD	current	2025-06-18 12:20:05+00
482	330	GBP	current	2025-10-08 01:53:51+00
483	330	USD	current	2026-05-17 00:00:00+00
484	331	USD	current	2025-12-17 13:19:13+00
485	332	TRY	current	2026-03-26 04:46:10+00
486	333	USD	current	2025-10-07 18:33:44+00
487	334	TRY	current	2023-03-04 14:47:17+00
488	334	TRY	savings	2023-04-04 13:16:17+00
489	335	GBP	current	2023-04-10 15:10:12+00
490	335	USD	current	2023-09-01 06:20:11+00
491	336	TRY	current	2023-02-17 07:15:38+00
492	337	TRY	current	2025-05-08 05:46:29+00
493	338	EUR	current	2023-07-19 18:08:45+00
494	338	USD	current	2023-09-01 06:21:55+00
495	339	EUR	current	2024-08-12 09:09:56+00
496	339	USD	current	2024-11-06 10:17:29+00
497	340	EUR	current	2026-02-23 08:13:24+00
498	341	USD	current	2025-02-12 21:16:27+00
499	341	EUR	current	2025-08-25 21:02:06+00
500	342	TRY	current	2026-03-25 16:12:26+00
501	342	USD	current	2026-05-17 00:00:00+00
502	343	TRY	current	2024-11-19 14:55:40+00
503	344	USD	current	2024-10-04 14:26:34+00
504	345	EUR	current	2023-07-05 02:18:44+00
505	346	TRY	current	2025-03-11 18:22:15+00
506	346	USD	current	2025-04-11 09:09:04+00
507	347	TRY	current	2024-08-09 07:55:45+00
508	348	TRY	current	2024-09-10 02:58:41+00
509	349	EUR	current	2024-12-25 22:19:22+00
510	349	USD	current	2025-02-21 05:06:57+00
511	350	EUR	current	2025-02-10 03:32:33+00
512	350	USD	current	2025-08-11 09:40:01+00
513	351	EUR	current	2023-09-15 03:46:54+00
514	352	TRY	current	2024-04-06 23:06:53+00
515	352	USD	current	2024-08-24 10:00:55+00
516	353	USD	current	2024-04-05 14:44:32+00
517	354	USD	current	2023-03-27 01:16:45+00
518	355	USD	current	2025-07-22 21:40:50+00
519	355	USD	savings	2025-09-07 08:14:36+00
520	356	USD	current	2024-10-28 08:03:57+00
521	357	USD	current	2023-12-05 07:24:08+00
522	357	EUR	current	2024-01-14 04:43:26+00
523	358	EUR	business	2023-01-02 08:22:41+00
524	359	EUR	current	2024-08-02 20:18:42+00
525	359	EUR	savings	2024-09-12 13:53:35+00
526	360	TRY	current	2023-04-16 19:27:33+00
527	361	USD	current	2024-05-19 01:27:32+00
528	361	USD	savings	2024-07-01 09:13:56+00
529	362	EUR	current	2025-11-01 03:06:04+00
530	362	USD	current	2026-02-27 14:32:13+00
531	363	GBP	business	2025-04-29 15:35:36+00
532	364	GBP	current	2023-09-10 20:21:37+00
533	365	GBP	business	2025-11-13 05:22:10+00
534	366	TRY	current	2023-06-24 01:04:02+00
535	366	USD	current	2023-12-15 23:39:55+00
536	367	USD	current	2023-10-01 03:19:03+00
537	367	EUR	current	2024-07-10 11:20:54+00
538	368	TRY	current	2025-10-29 18:21:44+00
539	369	EUR	current	2023-09-15 08:50:21+00
540	370	USD	current	2026-01-06 02:38:50+00
541	371	TRY	business	2025-06-15 21:33:52+00
542	371	USD	current	2025-09-02 19:52:35+00
543	372	USD	current	2023-02-21 18:10:23+00
544	373	EUR	current	2023-12-31 04:15:32+00
545	373	USD	current	2024-08-21 11:50:56+00
546	374	USD	current	2025-06-09 17:35:28+00
547	375	USD	current	2023-03-07 06:59:44+00
548	376	EUR	current	2025-11-19 15:24:17+00
549	377	GBP	current	2023-01-18 23:42:55+00
550	378	EUR	business	2025-01-16 12:26:41+00
551	378	USD	current	2025-09-02 17:48:29+00
552	379	USD	current	2026-02-07 21:25:38+00
553	379	EUR	current	2026-05-17 00:00:00+00
554	380	TRY	current	2024-02-24 13:44:06+00
555	381	USD	current	2025-08-08 00:52:19+00
556	381	EUR	current	2025-10-28 06:30:46+00
557	382	USD	current	2024-01-15 03:03:47+00
558	383	GBP	current	2025-12-03 07:39:10+00
559	384	TRY	current	2025-06-29 16:24:41+00
560	384	USD	current	2025-09-03 23:11:35+00
561	385	EUR	current	2025-02-08 22:31:01+00
562	385	USD	current	2025-10-15 12:09:42+00
563	386	USD	current	2025-02-08 05:11:57+00
564	387	EUR	current	2025-01-01 06:09:39+00
565	388	TRY	current	2024-12-21 20:37:05+00
566	388	USD	current	2025-10-11 04:30:05+00
567	389	TRY	current	2025-07-05 23:35:13+00
568	389	USD	current	2026-03-23 18:46:24+00
569	390	EUR	current	2024-12-27 03:48:31+00
570	391	TRY	current	2025-08-08 17:38:18+00
571	392	EUR	current	2024-12-23 17:11:54+00
572	392	USD	current	2025-02-28 20:46:25+00
573	392	EUR	savings	2025-02-14 13:35:38+00
574	393	TRY	current	2024-02-28 20:37:07+00
575	393	TRY	savings	2024-03-04 09:42:16+00
576	394	TRY	business	2024-08-16 06:10:32+00
577	395	USD	current	2026-03-30 07:40:15+00
578	395	EUR	current	2026-05-17 00:00:00+00
579	396	TRY	current	2025-10-31 06:05:31+00
580	397	GBP	current	2025-03-24 21:38:27+00
581	397	USD	current	2025-04-04 15:11:41+00
582	398	TRY	current	2025-12-01 19:42:58+00
583	399	USD	current	2025-12-06 00:31:13+00
584	399	EUR	current	2025-12-22 23:13:08+00
585	400	GBP	current	2023-09-05 21:10:36+00
586	400	USD	current	2024-03-15 14:12:04+00
\.

COPY finance.transactions (id, account_id, merchant_id, amount, currency, fee_amount, status, failure_reason, created_at) FROM stdin;
1	194	46	230.49	USD	2.77	completed	\N	2025-01-01 03:43:23+00
2	9	4	43.37	EUR	0.52	completed	\N	2025-01-01 04:02:06+00
3	387	31	96.73	GBP	1.93	completed	\N	2025-01-01 09:41:53+00
4	571	58	16.97	EUR	0.25	completed	\N	2025-01-02 02:31:00+00
5	193	1	2930.06	TRY	35.16	completed	\N	2025-01-02 09:31:05+00
6	502	34	2323.55	TRY	46.47	completed	\N	2025-01-02 11:02:59+00
7	101	34	88.63	EUR	1.77	completed	\N	2025-01-02 14:44:47+00
8	564	3	31.14	EUR	0.37	completed	\N	2025-01-03 09:47:06+00
9	83	4	49.09	EUR	0.59	completed	\N	2025-01-03 11:36:49+00
10	417	3	28.83	GBP	0.00	refunded	\N	2025-01-03 14:35:17+00
11	379	17	497.96	USD	0.00	failed	insufficient_funds	2025-01-03 17:43:55+00
12	114	53	30.33	EUR	0.76	completed	\N	2025-01-04 00:00:37+00
13	433	8	32.74	EUR	0.59	completed	\N	2025-01-04 00:11:10+00
14	111	49	75.79	USD	0.91	completed	\N	2025-01-04 02:14:18+00
15	547	32	33.20	USD	0.66	completed	\N	2025-01-04 10:45:21+00
16	403	60	10.39	USD	0.16	completed	\N	2025-01-04 11:15:44+00
17	468	6	46.31	USD	0.83	completed	\N	2025-01-04 13:34:57+00
18	86	31	153.23	GBP	3.06	completed	\N	2025-01-05 02:15:25+00
19	549	6	15.06	GBP	0.27	completed	\N	2025-01-05 03:20:22+00
20	135	2	237.52	USD	2.85	completed	\N	2025-01-05 03:58:07+00
21	18	37	6012.25	TRY	48.10	completed	\N	2025-01-05 07:36:41+00
22	494	21	68.44	USD	0.68	completed	\N	2025-01-05 15:27:47+00
23	18	49	3138.93	TRY	37.67	completed	\N	2025-01-06 04:08:55+00
24	82	23	100.00	EUR	1.00	completed	\N	2025-01-06 06:45:53+00
25	357	17	8988.02	TRY	179.76	completed	\N	2025-01-06 08:28:15+00
26	569	38	186.91	EUR	1.50	completed	\N	2025-01-06 10:50:48+00
27	370	20	4319.53	TRY	86.39	completed	\N	2025-01-06 13:37:44+00
28	526	16	17884.03	TRY	357.68	completed	\N	2025-01-06 14:18:49+00
29	474	21	53.99	USD	0.54	completed	\N	2025-01-06 17:06:04+00
30	30	10	25.36	USD	0.00	refunded	\N	2025-01-06 17:40:14+00
31	508	59	1015.11	TRY	15.23	completed	\N	2025-01-07 00:33:08+00
32	181	17	899.74	GBP	0.00	failed	insufficient_funds	2025-01-07 02:51:07+00
33	392	6	69.07	USD	1.24	completed	\N	2025-01-07 03:16:40+00
34	394	43	13.31	EUR	0.29	completed	\N	2025-01-07 12:54:49+00
35	317	19	913.53	USD	18.27	completed	\N	2025-01-07 19:05:40+00
36	420	1	20.04	EUR	0.24	completed	\N	2025-01-07 21:27:23+00
37	295	6	16.60	EUR	0.30	completed	\N	2025-01-07 23:46:49+00
38	181	49	47.96	GBP	0.58	completed	\N	2025-01-08 05:10:06+00
39	317	39	276.77	USD	2.21	completed	\N	2025-01-08 14:02:05+00
40	543	7	16.00	USD	0.29	completed	\N	2025-01-08 14:24:25+00
41	490	46	417.59	USD	5.01	completed	\N	2025-01-08 14:43:21+00
42	15	16	239.90	USD	4.80	completed	\N	2025-01-09 03:14:28+00
43	539	16	169.75	EUR	3.40	completed	\N	2025-01-09 07:37:38+00
44	349	2	1918.21	TRY	23.02	completed	\N	2025-01-09 19:29:37+00
45	190	22	1747.31	TRY	17.47	completed	\N	2025-01-10 04:54:29+00
46	208	11	2581.41	USD	0.00	failed	insufficient_funds	2025-01-10 05:12:53+00
47	9	28	785.63	EUR	12.57	completed	\N	2025-01-10 08:34:33+00
48	523	1	86.56	EUR	1.04	completed	\N	2025-01-10 16:32:54+00
49	114	51	86.94	EUR	2.17	completed	\N	2025-01-11 01:03:08+00
50	199	27	95.37	GBP	1.53	completed	\N	2025-01-11 02:08:12+00
51	430	24	2143.27	TRY	0.00	failed	limit_exceeded	2025-01-11 05:22:46+00
52	278	56	10.74	USD	0.00	failed	insufficient_funds	2025-01-11 10:27:09+00
53	516	17	305.40	USD	6.11	completed	\N	2025-01-11 10:43:42+00
54	158	45	10.04	USD	0.22	completed	\N	2025-01-11 15:08:56+00
55	209	33	1582.48	TRY	31.65	completed	\N	2025-01-11 18:14:02+00
56	232	60	22.56	USD	0.34	completed	\N	2025-01-11 20:29:15+00
57	199	7	64.13	GBP	1.15	completed	\N	2025-01-11 21:21:05+00
58	507	16	19893.02	TRY	397.86	completed	\N	2025-01-12 00:48:17+00
59	73	38	2804.07	TRY	22.43	completed	\N	2025-01-12 07:16:25+00
60	564	9	26.96	EUR	0.49	completed	\N	2025-01-12 23:59:34+00
61	537	21	35.59	EUR	0.36	completed	\N	2025-01-13 08:45:45+00
62	398	56	17.00	EUR	0.26	completed	\N	2025-01-13 16:46:09+00
63	117	54	81.97	EUR	2.05	completed	\N	2025-01-13 18:17:48+00
64	181	13	534.75	GBP	8.02	completed	\N	2025-01-14 05:57:17+00
65	198	37	185.38	EUR	1.48	completed	\N	2025-01-14 09:02:39+00
66	338	37	67.87	EUR	0.54	completed	\N	2025-01-14 11:00:42+00
67	398	8	39.50	EUR	0.71	completed	\N	2025-01-14 11:28:12+00
68	496	5	25.05	USD	0.30	completed	\N	2025-01-14 23:12:25+00
69	319	41	18.35	EUR	0.40	completed	\N	2025-01-14 23:24:17+00
70	14	6	42.71	EUR	0.77	completed	\N	2025-01-15 00:07:57+00
71	406	50	47.55	GBP	0.57	completed	\N	2025-01-15 03:32:50+00
72	524	27	484.29	EUR	7.75	completed	\N	2025-01-15 14:41:15+00
73	1	36	2823.00	TRY	22.58	completed	\N	2025-01-15 15:09:26+00
74	176	7	1489.48	TRY	26.81	completed	\N	2025-01-15 17:26:45+00
75	175	6	24.96	USD	0.45	completed	\N	2025-01-15 23:45:51+00
76	478	41	9.59	EUR	0.21	completed	\N	2025-01-16 03:02:45+00
77	240	7	54.02	EUR	0.97	completed	\N	2025-01-16 07:02:06+00
78	394	42	12.50	EUR	0.27	completed	\N	2025-01-16 11:21:50+00
79	420	4	43.19	EUR	0.52	completed	\N	2025-01-16 16:22:25+00
80	86	28	173.46	GBP	2.78	completed	\N	2025-01-16 16:24:29+00
81	515	9	10.24	USD	0.00	failed	insufficient_funds	2025-01-16 19:10:46+00
82	181	7	9.03	GBP	0.16	completed	\N	2025-01-17 11:48:26+00
83	503	4	50.40	USD	0.60	completed	\N	2025-01-17 15:50:48+00
84	365	6	53.64	EUR	0.97	completed	\N	2025-01-17 19:35:23+00
85	28	14	291.69	USD	4.38	completed	\N	2025-01-17 22:51:16+00
86	273	1	1982.66	TRY	23.79	completed	\N	2025-01-18 05:15:34+00
87	361	51	123.01	GBP	3.08	completed	\N	2025-01-18 12:00:34+00
88	186	56	418.54	TRY	6.28	completed	\N	2025-01-18 15:36:48+00
89	524	60	9.59	EUR	0.14	completed	\N	2025-01-19 10:12:05+00
90	331	8	23.69	USD	0.43	completed	\N	2025-01-19 11:38:53+00
91	496	6	22.75	USD	0.00	failed	card_declined	2025-01-19 11:41:56+00
92	2	1	18.13	EUR	0.22	completed	\N	2025-01-20 00:48:30+00
93	317	17	680.89	USD	13.62	completed	\N	2025-01-20 07:27:45+00
94	403	36	75.28	USD	0.60	completed	\N	2025-01-20 17:45:17+00
95	383	35	222.47	USD	0.00	refunded	\N	2025-01-20 22:22:20+00
96	151	7	19.81	USD	0.36	completed	\N	2025-01-21 10:42:25+00
97	348	8	82.28	USD	1.48	completed	\N	2025-01-21 18:30:33+00
98	348	36	107.23	USD	0.86	completed	\N	2025-01-21 18:43:57+00
99	348	11	4159.08	USD	62.39	completed	\N	2025-01-22 05:37:51+00
100	58	5	17.96	GBP	0.00	refunded	\N	2025-01-22 07:05:03+00
101	18	31	2388.76	TRY	47.78	completed	\N	2025-01-22 11:07:19+00
102	49	51	83.22	USD	2.08	completed	\N	2025-01-22 15:47:27+00
103	266	3	103.34	EUR	1.24	completed	\N	2025-01-22 17:48:04+00
104	128	44	425.43	TRY	9.36	completed	\N	2025-01-23 01:51:03+00
105	209	45	473.27	TRY	10.41	completed	\N	2025-01-23 06:35:43+00
106	564	2	80.18	EUR	0.96	completed	\N	2025-01-23 10:31:15+00
107	147	41	30.62	USD	0.67	completed	\N	2025-01-23 11:41:22+00
108	81	11	790.98	USD	11.86	completed	\N	2025-01-23 18:43:10+00
109	543	60	7.93	USD	0.12	completed	\N	2025-01-24 01:02:32+00
110	450	9	880.48	TRY	15.85	completed	\N	2025-01-24 06:27:49+00
111	32	31	99.88	GBP	2.00	completed	\N	2025-01-24 06:55:47+00
112	320	38	138.14	USD	1.11	completed	\N	2025-01-24 10:09:58+00
113	91	3	58.65	EUR	0.70	completed	\N	2025-01-24 18:28:49+00
114	410	2	63.52	GBP	0.00	failed	card_declined	2025-01-24 23:07:39+00
115	515	8	56.77	USD	1.02	completed	\N	2025-01-25 01:52:41+00
116	360	31	80.22	EUR	1.60	completed	\N	2025-01-25 02:22:37+00
117	79	56	12.30	EUR	0.18	completed	\N	2025-01-25 03:48:17+00
118	117	41	12.79	EUR	0.28	completed	\N	2025-01-25 11:21:25+00
119	537	16	386.38	EUR	7.73	completed	\N	2025-01-25 18:54:53+00
120	273	21	1552.53	TRY	15.53	completed	\N	2025-01-25 20:02:08+00
121	213	1	1431.37	TRY	17.18	completed	\N	2025-01-25 21:48:58+00
122	371	1	60.88	EUR	0.73	completed	\N	2025-01-26 00:23:06+00
123	208	19	577.27	USD	0.00	failed	limit_exceeded	2025-01-26 00:26:14+00
124	526	33	6257.05	TRY	0.00	failed	insufficient_funds	2025-01-26 00:35:32+00
125	463	23	45.48	GBP	0.45	completed	\N	2025-01-26 02:19:19+00
126	53	37	253.60	USD	2.03	completed	\N	2025-01-26 03:46:55+00
127	331	32	44.33	USD	0.89	completed	\N	2025-01-26 05:11:26+00
128	522	2	24.69	EUR	0.30	completed	\N	2025-01-26 08:48:54+00
129	124	3	17.41	GBP	0.21	completed	\N	2025-01-26 16:17:38+00
130	178	59	4.30	EUR	0.06	completed	\N	2025-01-26 17:34:39+00
131	134	46	1909.80	TRY	22.92	completed	\N	2025-01-26 22:25:44+00
132	35	33	13.45	EUR	0.27	completed	\N	2025-01-26 22:30:19+00
133	440	56	50.32	EUR	0.75	completed	\N	2025-01-27 03:16:59+00
134	439	5	68.73	USD	0.82	completed	\N	2025-01-27 04:05:53+00
135	163	20	15648.88	TRY	312.98	completed	\N	2025-01-27 04:24:52+00
136	403	23	44.29	USD	0.44	completed	\N	2025-01-27 07:57:56+00
137	514	59	564.57	TRY	8.47	completed	\N	2025-01-27 08:02:25+00
138	288	9	84.54	EUR	1.52	completed	\N	2025-01-27 09:00:07+00
139	328	26	424.02	EUR	6.78	completed	\N	2025-01-27 14:14:56+00
140	261	34	43.09	GBP	0.00	failed	insufficient_funds	2025-01-28 04:11:13+00
141	509	21	77.32	EUR	0.77	completed	\N	2025-01-28 05:18:22+00
142	72	8	88.40	EUR	1.59	completed	\N	2025-01-28 06:24:32+00
143	387	17	269.78	GBP	5.40	completed	\N	2025-01-28 13:02:33+00
144	536	21	60.71	USD	0.61	completed	\N	2025-01-29 00:07:16+00
145	208	6	28.25	USD	0.51	completed	\N	2025-01-29 02:30:34+00
146	361	21	46.15	GBP	0.46	completed	\N	2025-01-29 03:37:32+00
147	468	53	21.69	USD	0.54	completed	\N	2025-01-29 05:57:54+00
148	422	24	48.92	USD	0.49	completed	\N	2025-01-29 08:36:35+00
149	328	46	57.15	EUR	0.69	completed	\N	2025-01-29 18:21:02+00
150	328	2	31.92	EUR	0.38	completed	\N	2025-01-29 22:52:37+00
151	58	2	48.20	GBP	0.58	completed	\N	2025-01-30 07:11:19+00
152	476	3	19.75	EUR	0.24	completed	\N	2025-01-30 08:25:08+00
153	381	11	4472.14	TRY	67.08	completed	\N	2025-01-30 11:54:59+00
154	307	6	37.03	USD	0.67	completed	\N	2025-01-30 16:27:49+00
155	306	6	25.98	GBP	0.47	completed	\N	2025-01-30 19:23:59+00
156	365	22	72.35	EUR	0.72	completed	\N	2025-01-30 22:01:50+00
157	187	6	21.79	USD	0.39	completed	\N	2025-01-31 00:23:26+00
158	81	24	55.81	USD	0.56	completed	\N	2025-01-31 09:52:03+00
159	134	21	1556.66	TRY	15.57	completed	\N	2025-01-31 11:22:53+00
160	169	7	36.94	GBP	0.66	completed	\N	2025-01-31 13:50:01+00
161	169	48	68.56	GBP	0.82	completed	\N	2025-01-31 18:19:25+00
162	258	1	31.52	USD	0.38	completed	\N	2025-01-31 20:49:52+00
163	338	40	98.22	EUR	0.79	completed	\N	2025-02-01 01:33:54+00
164	422	26	2259.34	USD	36.15	completed	\N	2025-02-01 05:03:18+00
165	240	32	127.48	EUR	2.55	completed	\N	2025-02-01 07:29:31+00
166	569	6	140.06	EUR	2.52	completed	\N	2025-02-01 07:45:17+00
167	49	52	64.66	USD	1.62	completed	\N	2025-02-01 16:57:03+00
168	507	56	945.62	TRY	14.18	completed	\N	2025-02-01 17:53:26+00
169	213	25	1251.99	TRY	12.52	completed	\N	2025-02-01 18:00:35+00
170	319	27	985.75	EUR	15.77	completed	\N	2025-02-02 04:38:23+00
171	406	26	41.28	GBP	0.66	completed	\N	2025-02-02 05:51:17+00
172	163	16	4371.08	TRY	87.42	completed	\N	2025-02-02 06:44:13+00
173	178	43	14.82	EUR	0.33	completed	\N	2025-02-02 07:32:37+00
174	18	1	3115.45	TRY	37.39	completed	\N	2025-02-02 09:44:42+00
175	306	2	51.39	GBP	0.62	completed	\N	2025-02-02 14:36:43+00
176	302	1	31.24	EUR	0.37	completed	\N	2025-02-02 20:57:09+00
177	95	6	50.56	EUR	0.91	completed	\N	2025-02-03 21:40:53+00
178	446	38	100.88	USD	0.81	completed	\N	2025-02-03 23:25:37+00
179	576	51	5181.05	TRY	129.53	completed	\N	2025-02-04 00:31:25+00
180	86	6	39.18	GBP	0.71	completed	\N	2025-02-04 02:43:30+00
181	146	3	9.92	EUR	0.12	completed	\N	2025-02-04 04:47:57+00
182	569	40	125.20	EUR	1.00	completed	\N	2025-02-04 08:16:49+00
183	210	22	65.89	USD	0.66	completed	\N	2025-02-04 08:45:22+00
184	454	6	21.05	GBP	0.38	completed	\N	2025-02-04 14:18:32+00
185	450	12	27632.06	TRY	414.48	completed	\N	2025-02-04 15:24:02+00
186	455	37	131.70	EUR	1.05	completed	\N	2025-02-04 17:44:28+00
187	494	58	17.24	USD	0.26	completed	\N	2025-02-04 19:07:42+00
188	72	42	11.85	EUR	0.00	failed	limit_exceeded	2025-02-04 23:28:54+00
189	524	21	39.53	EUR	0.40	completed	\N	2025-02-05 01:18:48+00
190	285	25	74.31	GBP	0.00	failed	limit_exceeded	2025-02-05 04:13:54+00
191	27	39	63.93	EUR	0.51	completed	\N	2025-02-05 04:35:35+00
192	240	33	76.63	EUR	1.53	completed	\N	2025-02-05 06:26:51+00
193	356	41	16.29	GBP	0.36	completed	\N	2025-02-05 07:56:08+00
194	80	1	98.82	USD	1.19	completed	\N	2025-02-05 09:47:11+00
195	8	11	23200.25	TRY	348.00	completed	\N	2025-02-06 04:12:30+00
196	169	59	10.68	GBP	0.16	completed	\N	2025-02-06 16:51:47+00
197	27	2	22.53	EUR	0.27	completed	\N	2025-02-06 17:36:21+00
198	285	2	45.86	GBP	0.55	completed	\N	2025-02-07 03:26:08+00
199	516	53	52.23	USD	1.31	completed	\N	2025-02-07 07:03:51+00
200	545	8	26.76	USD	0.48	completed	\N	2025-02-07 09:31:32+00
201	1	49	4956.99	TRY	59.48	completed	\N	2025-02-07 17:44:46+00
202	15	3	24.27	USD	0.29	completed	\N	2025-02-08 10:37:51+00
203	49	14	1149.38	USD	0.00	failed	fraud_suspected	2025-02-08 14:34:52+00
204	218	1	63.95	USD	0.77	completed	\N	2025-02-08 20:40:33+00
205	420	12	90.97	EUR	1.36	completed	\N	2025-02-08 21:28:42+00
206	394	6	36.98	EUR	0.67	completed	\N	2025-02-09 01:15:00+00
207	73	12	3874.48	TRY	58.12	completed	\N	2025-02-09 02:38:19+00
208	248	2	85.40	USD	1.02	completed	\N	2025-02-09 10:39:14+00
209	421	27	215.15	USD	3.44	completed	\N	2025-02-09 19:28:37+00
210	445	44	11.15	USD	0.25	completed	\N	2025-02-10 07:30:09+00
211	536	59	5.53	USD	0.08	completed	\N	2025-02-10 07:59:47+00
212	478	44	9.80	EUR	0.22	completed	\N	2025-02-10 08:05:36+00
213	200	17	149.25	USD	2.99	completed	\N	2025-02-11 05:48:11+00
214	444	41	547.30	TRY	0.00	failed	insufficient_funds	2025-02-11 06:21:41+00
215	134	6	916.09	TRY	16.49	completed	\N	2025-02-11 17:20:06+00
216	336	36	3032.20	TRY	24.26	completed	\N	2025-02-11 17:26:37+00
217	493	31	189.12	EUR	3.78	completed	\N	2025-02-11 23:06:13+00
218	256	22	1867.36	TRY	18.67	completed	\N	2025-02-11 23:39:08+00
219	383	8	37.82	USD	0.68	completed	\N	2025-02-12 01:59:07+00
220	169	58	25.43	GBP	0.38	completed	\N	2025-02-12 04:39:09+00
221	585	43	11.62	GBP	0.26	completed	\N	2025-02-12 07:53:40+00
222	515	31	95.62	USD	1.91	completed	\N	2025-02-12 09:49:37+00
223	288	2	52.51	EUR	0.63	completed	\N	2025-02-12 21:09:07+00
224	96	56	21.76	USD	0.33	completed	\N	2025-02-12 22:13:55+00
225	114	36	329.31	EUR	2.63	completed	\N	2025-02-13 01:39:39+00
226	576	8	1047.75	TRY	18.86	completed	\N	2025-02-13 06:31:29+00
227	96	7	70.45	USD	1.27	completed	\N	2025-02-13 08:19:40+00
228	195	58	13.11	EUR	0.20	completed	\N	2025-02-13 09:17:22+00
229	365	57	27.61	EUR	0.41	completed	\N	2025-02-13 09:42:58+00
230	139	38	158.81	GBP	1.27	completed	\N	2025-02-13 13:35:32+00
231	571	11	523.03	EUR	7.85	completed	\N	2025-02-13 18:08:55+00
232	56	6	28.47	USD	0.51	completed	\N	2025-02-14 00:02:18+00
233	365	6	15.81	EUR	0.28	completed	\N	2025-02-14 02:50:44+00
234	539	59	13.87	EUR	0.21	completed	\N	2025-02-14 03:00:22+00
235	232	6	21.67	USD	0.39	completed	\N	2025-02-14 08:57:09+00
236	14	43	11.12	EUR	0.24	completed	\N	2025-02-14 10:27:15+00
237	381	58	895.25	TRY	13.43	completed	\N	2025-02-14 19:17:29+00
238	224	2	2479.57	TRY	29.75	completed	\N	2025-02-14 20:16:31+00
239	321	53	194.78	EUR	4.87	completed	\N	2025-02-14 22:51:58+00
240	174	1	33.71	USD	0.40	completed	\N	2025-02-15 04:23:16+00
241	14	41	5.85	EUR	0.13	completed	\N	2025-02-15 06:00:10+00
242	571	59	16.37	EUR	0.25	completed	\N	2025-02-15 12:22:04+00
243	449	32	5383.08	TRY	107.66	completed	\N	2025-02-15 16:55:05+00
244	561	1	68.32	EUR	0.82	completed	\N	2025-02-15 20:47:46+00
245	142	7	22.58	USD	0.41	completed	\N	2025-02-16 02:43:16+00
246	356	56	14.89	GBP	0.22	completed	\N	2025-02-16 05:36:29+00
247	88	23	58.92	EUR	0.59	completed	\N	2025-02-16 11:15:57+00
248	190	46	3703.66	TRY	44.44	completed	\N	2025-02-16 11:27:30+00
249	297	6	1689.32	TRY	30.41	completed	\N	2025-02-16 13:50:59+00
250	233	5	1598.51	TRY	19.18	completed	\N	2025-02-16 16:45:49+00
251	76	26	11099.89	TRY	177.60	completed	\N	2025-02-16 23:47:45+00
252	536	22	30.25	USD	0.30	completed	\N	2025-02-17 01:20:33+00
253	71	26	492.64	USD	0.00	refunded	\N	2025-02-17 11:03:33+00
254	329	33	71.88	EUR	1.44	completed	\N	2025-02-17 13:30:28+00
255	65	3	87.53	USD	1.05	completed	\N	2025-02-17 15:28:43+00
256	186	21	1752.88	TRY	17.53	completed	\N	2025-02-17 16:37:13+00
257	412	11	479.58	GBP	7.19	completed	\N	2025-02-18 10:29:35+00
258	532	4	19.20	GBP	0.23	completed	\N	2025-02-18 18:48:29+00
259	544	9	40.37	EUR	0.73	completed	\N	2025-02-18 22:29:59+00
260	278	1	17.16	USD	0.21	completed	\N	2025-02-18 22:57:53+00
261	417	59	8.49	GBP	0.13	completed	\N	2025-02-19 04:25:22+00
262	514	7	1066.35	TRY	19.19	completed	\N	2025-02-19 05:26:47+00
263	316	6	19.77	EUR	0.36	completed	\N	2025-02-19 06:49:14+00
264	327	21	1530.96	TRY	15.31	completed	\N	2025-02-19 08:11:40+00
265	121	5	29.62	EUR	0.36	completed	\N	2025-02-19 13:52:55+00
266	313	56	51.79	EUR	0.78	completed	\N	2025-02-19 21:05:17+00
267	543	6	15.68	USD	0.28	completed	\N	2025-02-19 23:45:57+00
268	1	21	1547.52	TRY	15.48	completed	\N	2025-02-20 00:43:33+00
269	218	3	68.01	USD	0.82	completed	\N	2025-02-20 00:56:48+00
270	31	8	11.29	USD	0.20	completed	\N	2025-02-20 10:24:15+00
271	379	26	134.81	USD	2.16	completed	\N	2025-02-20 13:14:06+00
272	504	6	32.93	EUR	0.59	completed	\N	2025-02-20 14:41:33+00
273	493	1	73.56	EUR	0.88	completed	\N	2025-02-20 18:43:25+00
274	241	6	501.63	TRY	9.03	completed	\N	2025-02-20 20:05:38+00
275	547	1	38.08	USD	0.46	completed	\N	2025-02-20 22:11:18+00
276	319	51	91.24	EUR	2.28	completed	\N	2025-02-21 00:36:44+00
277	457	33	123.44	GBP	2.47	completed	\N	2025-02-21 03:20:49+00
278	16	32	68.43	USD	1.37	completed	\N	2025-02-21 07:41:11+00
279	286	26	183.16	USD	2.93	completed	\N	2025-02-21 08:46:43+00
280	210	19	339.78	USD	6.80	completed	\N	2025-02-21 12:11:25+00
281	181	46	132.21	GBP	1.59	completed	\N	2025-02-21 19:07:31+00
282	210	56	6.45	USD	0.10	completed	\N	2025-02-22 06:31:59+00
283	175	32	67.09	USD	1.34	completed	\N	2025-02-22 14:41:37+00
284	586	47	86.61	USD	1.04	completed	\N	2025-02-22 16:46:24+00
285	316	31	40.34	EUR	0.81	completed	\N	2025-02-22 20:15:39+00
286	285	26	343.59	GBP	5.50	completed	\N	2025-02-23 00:56:49+00
287	9	4	81.19	EUR	0.97	completed	\N	2025-02-23 08:32:11+00
288	407	16	79.53	USD	1.59	completed	\N	2025-02-23 21:30:44+00
289	537	19	222.79	EUR	4.46	completed	\N	2025-02-23 23:16:05+00
290	167	6	32.69	USD	0.59	completed	\N	2025-02-24 04:52:14+00
291	321	6	32.49	EUR	0.58	completed	\N	2025-02-24 06:26:39+00
292	366	22	32.52	USD	0.33	completed	\N	2025-02-24 09:32:05+00
293	205	59	14.73	USD	0.22	completed	\N	2025-02-24 13:22:02+00
294	16	57	27.89	USD	0.42	completed	\N	2025-02-24 13:59:29+00
295	516	1	101.69	USD	1.22	completed	\N	2025-02-24 15:44:51+00
296	382	47	26.94	GBP	0.32	completed	\N	2025-02-24 15:54:47+00
297	200	8	34.17	USD	0.62	completed	\N	2025-02-24 20:29:12+00
298	96	18	652.43	USD	13.05	completed	\N	2025-02-25 01:39:24+00
299	387	4	108.22	GBP	1.30	completed	\N	2025-02-25 04:11:26+00
300	440	60	7.20	EUR	0.11	completed	\N	2025-02-25 16:27:49+00
301	321	32	55.50	EUR	1.11	completed	\N	2025-02-25 19:47:00+00
302	335	11	2462.30	EUR	36.93	completed	\N	2025-02-25 19:59:27+00
303	539	9	56.95	EUR	1.03	completed	\N	2025-02-25 22:59:28+00
304	521	58	14.27	USD	0.21	completed	\N	2025-02-26 00:50:42+00
305	520	3	37.91	USD	0.45	completed	\N	2025-02-26 04:10:46+00
306	287	6	28.17	USD	0.51	completed	\N	2025-02-26 05:02:59+00
307	398	2	19.26	EUR	0.23	completed	\N	2025-02-26 08:20:49+00
308	320	9	54.97	USD	0.99	completed	\N	2025-02-26 10:32:32+00
309	138	53	2159.39	TRY	53.98	completed	\N	2025-02-26 20:03:50+00
310	122	8	13.90	GBP	0.25	completed	\N	2025-02-26 20:04:15+00
311	204	47	56.24	EUR	0.67	completed	\N	2025-02-26 21:03:52+00
312	150	6	922.12	TRY	16.60	completed	\N	2025-02-26 23:42:48+00
313	444	10	1215.72	TRY	21.88	completed	\N	2025-02-27 04:15:49+00
314	304	1	24.53	USD	0.29	completed	\N	2025-02-27 10:39:24+00
315	193	32	1939.05	TRY	38.78	completed	\N	2025-02-27 15:00:50+00
316	173	6	21.06	EUR	0.38	completed	\N	2025-02-27 17:50:58+00
317	177	9	695.42	TRY	12.52	completed	\N	2025-02-28 00:31:04+00
318	76	42	831.64	TRY	18.30	completed	\N	2025-02-28 00:38:19+00
319	374	58	519.97	TRY	7.80	completed	\N	2025-02-28 01:01:19+00
320	14	31	36.17	EUR	0.72	completed	\N	2025-02-28 03:18:02+00
321	312	33	3626.85	TRY	72.54	completed	\N	2025-02-28 03:58:57+00
322	139	24	39.94	GBP	0.40	completed	\N	2025-02-28 04:23:17+00
323	285	59	11.52	GBP	0.17	completed	\N	2025-02-28 07:20:24+00
324	156	58	702.38	TRY	10.54	completed	\N	2025-02-28 12:25:54+00
325	507	12	35114.06	TRY	526.71	completed	\N	2025-02-28 13:44:02+00
326	193	51	2611.72	TRY	65.29	completed	\N	2025-02-28 15:19:19+00
327	62	1	15.77	USD	0.19	completed	\N	2025-02-28 15:31:28+00
328	395	2	43.73	GBP	0.52	completed	\N	2025-02-28 20:44:18+00
329	257	7	891.07	TRY	16.04	completed	\N	2025-02-28 21:20:38+00
330	355	39	4912.74	TRY	39.30	completed	\N	2025-02-28 21:22:20+00
331	461	56	20.70	USD	0.00	refunded	\N	2025-02-28 21:38:50+00
332	454	9	29.78	GBP	0.54	completed	\N	2025-03-01 09:57:03+00
333	91	5	42.07	EUR	0.50	completed	\N	2025-03-01 16:51:05+00
334	381	32	2867.08	TRY	57.34	completed	\N	2025-03-01 21:44:09+00
335	76	23	1481.72	TRY	14.82	completed	\N	2025-03-02 01:16:04+00
336	417	1	80.54	GBP	0.97	completed	\N	2025-03-02 01:59:26+00
337	297	43	607.71	TRY	13.37	completed	\N	2025-03-02 02:37:47+00
338	302	17	190.03	EUR	3.80	completed	\N	2025-03-02 03:39:24+00
339	181	9	24.91	GBP	0.45	completed	\N	2025-03-02 09:37:36+00
340	321	22	67.91	EUR	0.68	completed	\N	2025-03-02 12:55:50+00
341	336	47	2260.45	TRY	27.13	completed	\N	2025-03-02 17:47:11+00
342	493	59	22.41	EUR	0.34	completed	\N	2025-03-02 21:25:56+00
343	375	20	1267.30	USD	25.35	completed	\N	2025-03-03 17:26:35+00
344	101	3	25.93	EUR	0.31	completed	\N	2025-03-03 19:01:49+00
345	81	46	164.27	USD	1.97	completed	\N	2025-03-04 02:43:15+00
346	549	43	7.51	GBP	0.17	completed	\N	2025-03-04 10:35:09+00
347	205	56	27.94	USD	0.42	completed	\N	2025-03-04 18:15:01+00
348	286	56	32.40	USD	0.49	completed	\N	2025-03-04 22:46:40+00
349	106	56	34.94	USD	0.52	completed	\N	2025-03-05 01:05:39+00
350	18	58	697.56	TRY	10.46	completed	\N	2025-03-05 01:34:28+00
351	74	9	139.68	EUR	0.00	failed	card_declined	2025-03-05 01:59:20+00
352	339	58	907.17	TRY	13.61	completed	\N	2025-03-05 06:43:05+00
353	47	56	16.85	USD	0.25	completed	\N	2025-03-05 06:49:39+00
354	439	1	46.43	USD	0.56	completed	\N	2025-03-05 13:47:48+00
355	319	11	4241.83	EUR	63.63	completed	\N	2025-03-05 14:33:33+00
356	185	43	401.46	TRY	8.83	completed	\N	2025-03-05 22:05:39+00
357	576	59	740.75	TRY	11.11	completed	\N	2025-03-06 03:29:11+00
358	186	9	2407.65	TRY	43.34	completed	\N	2025-03-06 03:37:42+00
359	371	27	154.61	EUR	0.00	failed	insufficient_funds	2025-03-06 07:06:19+00
360	148	3	57.17	GBP	0.69	completed	\N	2025-03-06 10:39:31+00
361	109	37	46.30	USD	0.37	completed	\N	2025-03-06 14:18:22+00
362	186	9	750.00	TRY	13.50	completed	\N	2025-03-06 15:16:26+00
363	383	2	93.72	USD	1.12	completed	\N	2025-03-06 22:11:41+00
364	527	31	63.76	USD	1.28	completed	\N	2025-03-07 05:46:42+00
365	387	7	31.66	GBP	0.57	completed	\N	2025-03-07 14:53:54+00
366	170	4	86.79	USD	1.04	completed	\N	2025-03-07 18:21:04+00
367	122	1	49.08	GBP	0.59	completed	\N	2025-03-07 20:15:19+00
368	440	56	43.76	EUR	0.66	completed	\N	2025-03-07 23:41:11+00
369	468	9	21.70	USD	0.39	completed	\N	2025-03-08 06:02:10+00
370	350	9	41.73	USD	0.75	completed	\N	2025-03-08 07:02:49+00
371	381	16	34395.64	TRY	687.91	completed	\N	2025-03-08 09:50:54+00
372	204	9	29.03	EUR	0.52	completed	\N	2025-03-08 13:29:50+00
373	454	1	27.32	GBP	0.33	completed	\N	2025-03-08 15:05:37+00
374	393	36	148.29	EUR	1.19	completed	\N	2025-03-08 19:04:08+00
375	524	9	71.12	EUR	1.28	completed	\N	2025-03-09 15:52:49+00
376	313	27	136.85	EUR	2.19	completed	\N	2025-03-09 17:19:55+00
377	382	58	13.68	GBP	0.21	completed	\N	2025-03-09 19:52:49+00
378	69	4	1070.90	TRY	12.85	completed	\N	2025-03-10 00:05:06+00
379	444	9	2394.08	TRY	43.09	completed	\N	2025-03-10 01:07:39+00
380	489	1	44.62	GBP	0.54	completed	\N	2025-03-10 04:53:17+00
381	8	8	6169.59	TRY	111.05	completed	\N	2025-03-10 09:21:37+00
382	321	36	222.29	EUR	1.78	completed	\N	2025-03-10 12:30:33+00
383	509	9	95.01	EUR	1.71	completed	\N	2025-03-10 23:57:23+00
384	395	6	25.59	GBP	0.46	completed	\N	2025-03-11 00:50:16+00
385	196	56	11.49	GBP	0.17	completed	\N	2025-03-11 01:10:11+00
386	527	8	44.15	USD	0.79	completed	\N	2025-03-11 04:40:17+00
387	150	46	3927.10	TRY	47.13	completed	\N	2025-03-11 05:50:29+00
388	319	26	784.30	EUR	12.55	completed	\N	2025-03-11 06:16:37+00
389	319	7	30.76	EUR	0.55	completed	\N	2025-03-11 07:18:47+00
390	174	9	40.72	USD	0.73	completed	\N	2025-03-11 08:23:17+00
391	338	33	68.92	EUR	1.38	completed	\N	2025-03-11 08:52:01+00
392	394	1	24.69	EUR	0.30	completed	\N	2025-03-11 11:56:02+00
393	14	56	11.89	EUR	0.18	completed	\N	2025-03-11 12:33:17+00
394	257	21	2283.58	TRY	22.84	completed	\N	2025-03-11 18:49:27+00
395	135	40	49.46	USD	0.40	completed	\N	2025-03-12 00:10:28+00
396	128	4	861.20	TRY	10.33	completed	\N	2025-03-12 02:15:00+00
397	129	41	14.23	USD	0.31	completed	\N	2025-03-12 11:52:15+00
398	96	1	27.91	USD	0.33	completed	\N	2025-03-12 18:53:52+00
399	88	19	323.15	EUR	6.46	completed	\N	2025-03-12 21:57:46+00
400	193	6	2305.83	TRY	41.50	completed	\N	2025-03-13 03:27:29+00
401	452	4	205.97	USD	2.47	completed	\N	2025-03-13 13:25:21+00
402	56	1	136.48	USD	0.00	failed	fraud_suspected	2025-03-13 13:45:37+00
403	54	51	168.08	EUR	4.20	completed	\N	2025-03-13 20:26:01+00
404	416	10	32.60	USD	0.59	completed	\N	2025-03-13 20:59:26+00
405	365	7	11.36	EUR	0.20	completed	\N	2025-03-14 04:33:17+00
406	30	56	8.34	USD	0.13	completed	\N	2025-03-14 05:06:16+00
407	409	6	54.28	EUR	0.98	completed	\N	2025-03-14 05:18:48+00
408	115	42	490.00	TRY	10.78	completed	\N	2025-03-14 09:02:30+00
409	82	52	180.83	EUR	4.52	completed	\N	2025-03-14 11:17:10+00
410	163	17	1853.13	TRY	37.06	completed	\N	2025-03-14 13:21:06+00
411	505	32	3421.71	TRY	68.43	completed	\N	2025-03-14 14:15:03+00
412	295	22	34.37	EUR	0.34	completed	\N	2025-03-14 14:55:07+00
413	430	38	5468.94	TRY	43.75	completed	\N	2025-03-14 20:32:36+00
414	331	6	19.92	USD	0.36	completed	\N	2025-03-14 21:19:41+00
415	537	2	90.33	EUR	1.08	completed	\N	2025-03-14 23:12:38+00
416	505	1	1156.32	TRY	13.88	completed	\N	2025-03-15 07:19:08+00
417	505	43	557.88	TRY	12.27	completed	\N	2025-03-15 12:52:01+00
418	338	5	81.26	EUR	0.98	completed	\N	2025-03-15 20:22:34+00
419	282	1	11.69	USD	0.14	completed	\N	2025-03-16 02:19:01+00
420	535	6	35.43	USD	0.64	completed	\N	2025-03-16 12:28:05+00
421	181	37	96.46	GBP	0.77	completed	\N	2025-03-16 17:43:01+00
422	51	36	194.45	EUR	1.56	completed	\N	2025-03-16 22:38:41+00
423	170	2	24.16	USD	0.29	completed	\N	2025-03-17 03:10:17+00
424	319	21	94.48	EUR	0.94	completed	\N	2025-03-17 07:55:23+00
425	59	56	415.89	TRY	6.24	completed	\N	2025-03-17 08:15:43+00
426	324	13	174.53	USD	2.62	completed	\N	2025-03-17 10:43:24+00
427	2	2	9.06	EUR	0.11	completed	\N	2025-03-17 11:03:05+00
428	279	37	78.45	USD	0.63	completed	\N	2025-03-17 11:43:04+00
429	14	38	59.70	EUR	0.48	completed	\N	2025-03-17 19:17:57+00
430	88	46	118.56	EUR	1.42	completed	\N	2025-03-17 19:55:54+00
431	81	16	590.85	USD	11.82	completed	\N	2025-03-17 21:13:25+00
432	549	24	55.83	GBP	0.56	completed	\N	2025-03-18 01:07:22+00
433	355	21	4534.50	TRY	45.35	completed	\N	2025-03-18 04:49:20+00
434	357	49	5986.58	TRY	71.84	completed	\N	2025-03-18 06:20:48+00
435	82	12	440.92	EUR	6.61	completed	\N	2025-03-18 21:52:51+00
436	379	56	49.05	USD	0.74	completed	\N	2025-03-19 01:37:10+00
437	449	1	948.08	TRY	11.38	completed	\N	2025-03-19 04:51:26+00
438	135	57	15.48	USD	0.23	completed	\N	2025-03-19 05:39:48+00
439	537	3	115.16	EUR	1.38	completed	\N	2025-03-19 18:04:41+00
440	34	31	152.95	USD	3.06	completed	\N	2025-03-20 00:00:17+00
441	267	26	774.45	USD	12.39	completed	\N	2025-03-20 05:07:56+00
442	319	40	184.30	EUR	1.47	completed	\N	2025-03-20 10:54:19+00
443	114	7	31.32	EUR	0.56	completed	\N	2025-03-20 11:31:32+00
444	549	57	10.51	GBP	0.16	completed	\N	2025-03-20 12:00:56+00
445	214	7	33.00	USD	0.00	failed	insufficient_funds	2025-03-20 13:02:23+00
446	66	28	2007.89	EUR	32.13	completed	\N	2025-03-20 17:50:04+00
447	49	49	1308.34	USD	15.70	completed	\N	2025-03-20 22:56:09+00
448	335	10	37.29	EUR	0.67	completed	\N	2025-03-21 08:33:10+00
449	388	52	93.49	USD	2.34	completed	\N	2025-03-21 09:45:26+00
450	82	54	345.07	EUR	8.63	completed	\N	2025-03-21 15:29:18+00
451	245	36	152.56	USD	1.22	completed	\N	2025-03-21 21:56:32+00
452	335	11	353.70	EUR	5.31	completed	\N	2025-03-22 00:21:53+00
453	537	60	26.45	EUR	0.40	completed	\N	2025-03-22 05:53:06+00
454	280	17	667.98	EUR	13.36	completed	\N	2025-03-22 08:27:01+00
455	359	2	75.24	USD	0.90	completed	\N	2025-03-22 10:52:24+00
456	422	22	55.34	USD	0.55	completed	\N	2025-03-22 13:32:24+00
457	134	7	530.30	TRY	9.55	completed	\N	2025-03-22 14:56:56+00
458	254	26	39762.62	TRY	0.00	failed	card_declined	2025-03-22 20:49:05+00
459	315	14	1323.08	GBP	19.85	completed	\N	2025-03-22 21:02:29+00
460	412	21	68.98	GBP	0.69	completed	\N	2025-03-22 21:12:05+00
461	284	16	204.48	USD	4.09	completed	\N	2025-03-23 00:19:58+00
462	511	3	73.30	EUR	0.88	completed	\N	2025-03-23 00:33:16+00
463	328	3	54.24	EUR	0.65	completed	\N	2025-03-23 12:19:32+00
464	250	44	272.72	TRY	6.00	completed	\N	2025-03-23 13:00:15+00
465	66	11	1627.65	EUR	24.41	completed	\N	2025-03-23 14:42:14+00
466	366	7	43.30	USD	0.78	completed	\N	2025-03-23 18:48:47+00
467	96	41	15.36	USD	0.34	completed	\N	2025-03-24 07:00:34+00
468	15	47	36.04	USD	0.43	completed	\N	2025-03-24 08:18:27+00
469	242	10	46.49	USD	0.00	failed	card_declined	2025-03-24 08:53:55+00
470	572	26	317.14	USD	5.07	completed	\N	2025-03-24 09:50:22+00
471	59	23	2173.90	TRY	21.74	completed	\N	2025-03-24 11:05:46+00
472	393	9	18.80	EUR	0.34	completed	\N	2025-03-24 12:27:03+00
473	195	35	43.43	EUR	0.00	refunded	\N	2025-03-24 16:37:54+00
474	62	6	35.65	USD	0.64	completed	\N	2025-03-24 17:33:14+00
475	493	41	9.35	EUR	0.21	completed	\N	2025-03-25 06:35:13+00
476	508	6	674.42	TRY	12.14	completed	\N	2025-03-25 08:19:37+00
477	419	26	578.12	EUR	9.25	completed	\N	2025-03-25 08:39:57+00
478	80	56	7.24	USD	0.11	completed	\N	2025-03-25 12:44:58+00
479	576	29	17288.23	TRY	276.61	completed	\N	2025-03-25 13:43:08+00
480	237	58	13.11	EUR	0.20	completed	\N	2025-03-25 17:01:29+00
481	330	1	53.62	GBP	0.00	failed	limit_exceeded	2025-03-26 01:02:55+00
482	375	21	62.97	USD	0.63	completed	\N	2025-03-26 02:09:00+00
483	134	1	2006.44	TRY	24.08	completed	\N	2025-03-26 06:26:47+00
484	410	47	62.45	GBP	0.75	completed	\N	2025-03-26 08:52:13+00
485	493	41	10.12	EUR	0.22	completed	\N	2025-03-26 14:31:20+00
486	282	26	236.23	USD	0.00	refunded	\N	2025-03-26 19:04:38+00
487	310	9	32.24	EUR	0.58	completed	\N	2025-03-27 01:28:28+00
488	524	47	76.15	EUR	0.91	completed	\N	2025-03-27 02:07:51+00
489	491	40	2212.20	TRY	0.00	refunded	\N	2025-03-27 09:44:06+00
490	382	22	115.12	GBP	1.15	completed	\N	2025-03-27 09:47:18+00
491	88	32	93.16	EUR	1.86	completed	\N	2025-03-27 14:21:07+00
492	536	34	131.65	USD	2.63	completed	\N	2025-03-27 18:49:40+00
493	421	33	44.67	USD	0.89	completed	\N	2025-03-27 22:42:09+00
494	167	6	39.37	USD	0.71	completed	\N	2025-03-27 23:52:39+00
495	117	36	33.11	EUR	0.26	completed	\N	2025-03-28 03:00:27+00
496	444	57	500.79	TRY	7.51	completed	\N	2025-03-28 05:38:15+00
497	170	1	25.53	USD	0.31	completed	\N	2025-03-28 07:19:22+00
498	507	10	898.93	TRY	16.18	completed	\N	2025-03-28 08:26:52+00
499	580	31	56.24	GBP	0.00	failed	card_declined	2025-03-28 11:18:21+00
500	175	37	138.63	USD	1.11	completed	\N	2025-03-28 14:20:12+00
501	120	47	54.14	EUR	0.65	completed	\N	2025-03-28 15:26:56+00
502	282	6	7.15	USD	0.13	completed	\N	2025-03-29 15:09:58+00
503	108	8	42.88	EUR	0.77	completed	\N	2025-03-29 23:12:15+00
504	174	31	141.25	USD	2.83	completed	\N	2025-03-30 00:21:50+00
505	286	1	15.47	USD	0.19	completed	\N	2025-03-30 06:04:59+00
506	66	52	191.00	EUR	4.78	completed	\N	2025-03-30 10:15:43+00
507	205	22	31.16	USD	0.31	completed	\N	2025-03-30 12:08:55+00
508	27	37	80.12	EUR	0.64	completed	\N	2025-03-30 13:27:40+00
509	319	51	81.47	EUR	2.04	completed	\N	2025-03-30 16:23:47+00
510	407	28	191.24	USD	3.06	completed	\N	2025-03-31 10:50:43+00
511	16	17	379.44	USD	7.59	completed	\N	2025-03-31 16:01:23+00
512	459	34	1370.37	TRY	27.41	completed	\N	2025-03-31 16:37:35+00
513	8	8	2343.63	TRY	42.19	completed	\N	2025-04-01 03:21:02+00
514	218	7	19.24	USD	0.35	completed	\N	2025-04-01 05:37:40+00
515	311	14	523.52	USD	0.00	refunded	\N	2025-04-01 12:08:27+00
516	524	2	30.41	EUR	0.36	completed	\N	2025-04-02 04:58:06+00
517	335	6	17.90	EUR	0.32	completed	\N	2025-04-02 07:11:21+00
518	398	24	69.87	EUR	0.70	completed	\N	2025-04-02 07:37:09+00
519	115	24	1467.73	TRY	14.68	completed	\N	2025-04-02 08:56:27+00
520	371	37	79.20	EUR	0.63	completed	\N	2025-04-02 10:36:00+00
521	455	6	39.73	EUR	0.72	completed	\N	2025-04-02 15:01:37+00
522	523	21	75.10	EUR	0.75	completed	\N	2025-04-03 00:06:48+00
523	199	1	17.88	GBP	0.21	completed	\N	2025-04-03 02:26:21+00
524	14	41	12.94	EUR	0.28	completed	\N	2025-04-03 02:51:30+00
525	3	59	8.00	EUR	0.12	completed	\N	2025-04-03 04:38:49+00
526	304	56	16.77	USD	0.25	completed	\N	2025-04-03 06:44:48+00
527	77	21	82.69	EUR	0.83	completed	\N	2025-04-03 12:51:59+00
528	459	21	1740.88	TRY	17.41	completed	\N	2025-04-03 21:23:17+00
529	245	5	44.22	USD	0.00	refunded	\N	2025-04-04 10:11:19+00
530	199	11	391.54	GBP	5.87	completed	\N	2025-04-04 23:55:44+00
531	78	21	39.31	EUR	0.39	completed	\N	2025-04-05 06:08:13+00
532	411	6	37.88	EUR	0.68	completed	\N	2025-04-05 08:17:31+00
533	308	3	36.90	USD	0.44	completed	\N	2025-04-05 18:28:57+00
534	383	44	13.56	USD	0.30	completed	\N	2025-04-06 07:30:55+00
535	322	2	48.84	EUR	0.59	completed	\N	2025-04-06 13:26:48+00
536	1	7	960.77	TRY	17.29	completed	\N	2025-04-06 15:26:56+00
537	393	13	645.45	EUR	9.68	completed	\N	2025-04-07 02:59:47+00
538	393	49	217.01	EUR	2.60	completed	\N	2025-04-07 07:47:30+00
539	157	22	104.13	EUR	1.04	completed	\N	2025-04-07 14:05:10+00
540	176	3	1745.46	TRY	20.95	completed	\N	2025-04-07 16:21:00+00
541	349	2	931.18	TRY	11.17	completed	\N	2025-04-07 17:45:31+00
542	381	18	12777.93	TRY	255.56	completed	\N	2025-04-07 18:50:14+00
543	151	9	45.52	USD	0.82	completed	\N	2025-04-08 05:36:14+00
544	1	16	16158.54	TRY	323.17	completed	\N	2025-04-08 08:29:38+00
545	134	56	763.87	TRY	11.46	completed	\N	2025-04-08 08:45:52+00
546	516	26	514.70	USD	8.24	completed	\N	2025-04-08 09:29:10+00
547	532	1	63.82	GBP	0.77	completed	\N	2025-04-08 16:30:48+00
548	239	6	22.58	EUR	0.41	completed	\N	2025-04-08 19:46:24+00
549	96	2	95.42	USD	0.00	refunded	\N	2025-04-08 23:02:51+00
550	1	9	1179.09	TRY	21.22	completed	\N	2025-04-09 05:46:51+00
551	273	42	403.71	TRY	8.88	completed	\N	2025-04-09 07:01:07+00
552	522	42	39.62	EUR	0.87	completed	\N	2025-04-09 08:17:47+00
553	151	27	278.87	USD	4.46	completed	\N	2025-04-09 10:54:57+00
554	350	11	259.81	USD	3.90	completed	\N	2025-04-09 15:07:34+00
555	509	32	129.28	EUR	2.59	completed	\N	2025-04-09 15:08:52+00
556	454	18	308.28	GBP	6.17	completed	\N	2025-04-09 19:14:29+00
557	508	1	1170.44	TRY	14.05	completed	\N	2025-04-09 19:57:30+00
558	181	48	88.88	GBP	1.07	completed	\N	2025-04-10 04:15:01+00
559	392	56	15.01	USD	0.00	refunded	\N	2025-04-10 08:45:42+00
560	547	46	249.17	USD	2.99	completed	\N	2025-04-10 11:45:10+00
561	175	37	72.34	USD	0.58	completed	\N	2025-04-10 11:57:00+00
562	288	26	244.95	EUR	3.92	completed	\N	2025-04-10 15:54:47+00
563	14	9	46.53	EUR	0.84	completed	\N	2025-04-10 17:40:19+00
564	77	45	13.56	EUR	0.30	completed	\N	2025-04-10 19:39:39+00
565	137	1	42.19	EUR	0.51	completed	\N	2025-04-11 00:22:46+00
566	282	56	24.05	USD	0.36	completed	\N	2025-04-11 02:10:16+00
567	163	26	25075.46	TRY	401.21	completed	\N	2025-04-11 02:16:28+00
568	323	7	46.48	EUR	0.84	completed	\N	2025-04-11 02:54:45+00
569	379	17	1277.55	USD	25.55	completed	\N	2025-04-11 08:31:27+00
570	163	22	1267.77	TRY	12.68	completed	\N	2025-04-11 20:56:28+00
571	454	12	264.01	GBP	3.96	completed	\N	2025-04-11 21:00:18+00
572	487	2	2933.39	TRY	35.20	completed	\N	2025-04-12 00:39:17+00
573	317	51	40.20	USD	1.01	completed	\N	2025-04-12 12:01:32+00
574	395	7	93.47	GBP	1.68	completed	\N	2025-04-12 12:21:26+00
575	70	3	26.58	EUR	0.32	completed	\N	2025-04-12 17:07:53+00
576	581	5	26.40	USD	0.32	completed	\N	2025-04-12 23:31:04+00
577	444	59	1164.70	TRY	17.47	completed	\N	2025-04-12 23:38:52+00
578	56	36	97.35	USD	0.78	completed	\N	2025-04-13 00:23:31+00
579	307	47	130.70	USD	1.57	completed	\N	2025-04-13 01:42:35+00
580	71	19	406.41	USD	8.13	completed	\N	2025-04-13 07:42:04+00
581	164	15	18398.18	TRY	275.97	completed	\N	2025-04-13 08:56:05+00
582	169	7	23.30	GBP	0.42	completed	\N	2025-04-13 10:27:27+00
583	412	10	75.56	GBP	1.36	completed	\N	2025-04-13 13:27:36+00
584	508	44	754.10	TRY	16.59	completed	\N	2025-04-14 00:43:52+00
585	297	56	819.86	TRY	12.30	completed	\N	2025-04-14 03:49:43+00
586	59	7	1037.43	TRY	18.67	completed	\N	2025-04-14 06:30:18+00
587	1	12	14373.61	TRY	215.60	completed	\N	2025-04-14 08:24:25+00
588	319	18	646.08	EUR	12.92	completed	\N	2025-04-14 15:19:29+00
589	382	41	5.80	GBP	0.13	completed	\N	2025-04-14 15:57:11+00
590	521	16	763.78	USD	15.28	completed	\N	2025-04-14 17:04:47+00
591	175	27	105.99	USD	1.70	completed	\N	2025-04-14 22:41:39+00
592	511	53	201.94	EUR	5.05	completed	\N	2025-04-14 23:50:24+00
593	18	41	635.87	TRY	13.99	completed	\N	2025-04-15 01:36:30+00
594	509	43	13.63	EUR	0.30	completed	\N	2025-04-15 03:21:11+00
595	311	9	68.43	USD	1.23	completed	\N	2025-04-15 04:14:24+00
596	181	6	16.90	GBP	0.30	completed	\N	2025-04-15 11:24:45+00
597	374	13	23956.76	TRY	359.35	completed	\N	2025-04-15 12:41:20+00
598	149	9	23.67	USD	0.43	completed	\N	2025-04-15 13:27:19+00
599	536	3	21.82	USD	0.26	completed	\N	2025-04-15 17:32:58+00
600	407	41	8.30	USD	0.18	completed	\N	2025-04-15 20:40:33+00
601	30	6	17.62	USD	0.32	completed	\N	2025-04-15 22:32:23+00
602	188	13	768.34	EUR	11.53	completed	\N	2025-04-16 00:42:13+00
603	58	7	27.00	GBP	0.49	completed	\N	2025-04-16 01:16:00+00
604	261	1	43.70	GBP	0.52	completed	\N	2025-04-16 03:18:52+00
605	83	6	67.01	EUR	1.21	completed	\N	2025-04-16 07:40:07+00
606	295	59	11.48	EUR	0.17	completed	\N	2025-04-16 13:53:58+00
607	328	10	17.44	EUR	0.31	completed	\N	2025-04-16 16:06:59+00
608	336	59	518.11	TRY	7.77	completed	\N	2025-04-17 01:05:20+00
609	59	9	2552.31	TRY	45.94	completed	\N	2025-04-17 02:47:35+00
610	278	31	68.17	USD	1.36	completed	\N	2025-04-17 06:01:44+00
611	411	27	774.08	EUR	12.39	completed	\N	2025-04-17 10:09:35+00
612	249	2	10.89	USD	0.13	completed	\N	2025-04-17 11:50:23+00
613	202	28	915.61	EUR	14.65	completed	\N	2025-04-17 12:58:16+00
614	18	5	958.03	TRY	11.50	completed	\N	2025-04-17 16:20:12+00
615	317	26	591.34	USD	9.46	completed	\N	2025-04-17 18:28:27+00
616	320	8	82.27	USD	1.48	completed	\N	2025-04-17 22:24:26+00
617	205	13	449.40	USD	6.74	completed	\N	2025-04-18 00:20:17+00
618	218	8	99.71	USD	1.79	completed	\N	2025-04-18 10:34:32+00
619	348	57	38.63	USD	0.58	completed	\N	2025-04-18 14:32:13+00
620	349	2	1100.66	TRY	13.21	completed	\N	2025-04-18 14:54:42+00
621	365	47	24.12	EUR	0.29	completed	\N	2025-04-18 15:00:40+00
622	110	5	32.44	EUR	0.39	completed	\N	2025-04-18 18:49:25+00
623	417	1	89.83	GBP	1.08	completed	\N	2025-04-18 19:18:17+00
624	137	7	37.26	EUR	0.67	completed	\N	2025-04-19 04:14:51+00
625	346	1	1149.83	TRY	13.80	completed	\N	2025-04-19 04:52:29+00
626	80	1	122.03	USD	1.46	completed	\N	2025-04-19 04:56:28+00
627	455	54	45.04	EUR	1.13	completed	\N	2025-04-19 14:45:14+00
628	564	1	51.93	EUR	0.62	completed	\N	2025-04-19 17:30:43+00
629	263	32	183.87	EUR	3.68	completed	\N	2025-04-20 00:50:11+00
630	61	37	2006.15	TRY	16.05	completed	\N	2025-04-20 04:37:41+00
631	417	56	23.70	GBP	0.36	completed	\N	2025-04-20 20:57:20+00
632	55	21	41.67	EUR	0.42	completed	\N	2025-04-20 21:06:02+00
633	462	21	52.50	USD	0.53	completed	\N	2025-04-21 04:39:04+00
634	365	1	112.88	EUR	1.35	completed	\N	2025-04-21 04:50:00+00
635	333	41	24.60	EUR	0.54	completed	\N	2025-04-21 05:01:50+00
636	196	21	37.38	GBP	0.37	completed	\N	2025-04-21 07:19:36+00
637	447	3	1098.90	TRY	13.19	completed	\N	2025-04-21 08:12:05+00
638	534	13	10166.98	TRY	152.50	completed	\N	2025-04-21 08:47:36+00
639	101	2	55.87	EUR	0.67	completed	\N	2025-04-21 11:14:07+00
640	514	4	766.16	TRY	9.19	completed	\N	2025-04-21 16:13:38+00
641	381	2	715.97	TRY	8.59	completed	\N	2025-04-22 00:53:04+00
642	283	56	29.99	USD	0.00	failed	card_declined	2025-04-22 01:41:58+00
643	516	16	919.99	USD	18.40	completed	\N	2025-04-22 15:11:02+00
644	35	56	26.34	EUR	0.40	completed	\N	2025-04-22 21:59:00+00
645	455	13	5774.35	EUR	86.62	completed	\N	2025-04-22 22:36:44+00
646	417	58	12.33	GBP	0.18	completed	\N	2025-04-23 04:28:30+00
647	202	1	26.62	EUR	0.32	completed	\N	2025-04-23 06:26:19+00
648	420	11	953.67	EUR	14.31	completed	\N	2025-04-23 08:23:30+00
649	279	13	121.99	USD	1.83	completed	\N	2025-04-23 12:04:09+00
650	210	28	326.40	USD	5.22	completed	\N	2025-04-23 13:57:14+00
651	135	7	59.54	USD	1.07	completed	\N	2025-04-23 22:38:07+00
652	107	31	87.85	USD	1.76	completed	\N	2025-04-24 04:32:35+00
653	515	15	285.06	USD	4.28	completed	\N	2025-04-24 05:17:17+00
654	164	42	773.45	TRY	17.02	completed	\N	2025-04-24 10:54:52+00
655	361	52	142.80	GBP	3.57	completed	\N	2025-04-24 10:56:44+00
656	412	56	29.35	GBP	0.44	completed	\N	2025-04-24 15:17:01+00
657	73	9	1114.67	TRY	20.06	completed	\N	2025-04-24 20:07:07+00
658	177	1	1071.98	TRY	12.86	completed	\N	2025-04-24 23:50:13+00
659	412	21	101.08	GBP	0.00	failed	limit_exceeded	2025-04-25 02:40:52+00
660	285	18	110.10	GBP	2.20	completed	\N	2025-04-25 04:00:40+00
661	186	27	17456.76	TRY	279.31	completed	\N	2025-04-25 05:59:27+00
662	535	59	19.23	USD	0.29	completed	\N	2025-04-25 08:14:25+00
663	395	37	58.14	GBP	0.47	completed	\N	2025-04-25 08:50:25+00
664	173	3	12.71	EUR	0.15	completed	\N	2025-04-25 09:51:06+00
665	319	51	49.63	EUR	1.24	completed	\N	2025-04-25 21:51:55+00
666	305	5	6833.02	TRY	0.00	failed	limit_exceeded	2025-04-26 03:03:27+00
667	181	57	9.69	GBP	0.15	completed	\N	2025-04-26 04:31:22+00
668	420	31	32.96	EUR	0.66	completed	\N	2025-04-26 07:16:12+00
669	394	43	13.82	EUR	0.30	completed	\N	2025-04-26 13:07:09+00
670	468	41	9.96	USD	0.22	completed	\N	2025-04-26 17:07:28+00
671	130	42	507.38	TRY	11.16	completed	\N	2025-04-27 09:47:01+00
672	114	22	102.15	EUR	0.00	failed	insufficient_funds	2025-04-27 14:34:21+00
673	10	54	4206.22	TRY	105.16	completed	\N	2025-04-27 19:43:35+00
674	388	49	462.02	USD	5.54	completed	\N	2025-04-27 20:25:24+00
675	383	1	57.27	USD	0.69	completed	\N	2025-04-27 22:06:45+00
676	169	8	26.84	GBP	0.48	completed	\N	2025-04-28 01:31:37+00
677	233	48	3689.21	TRY	44.27	completed	\N	2025-04-28 01:31:46+00
678	374	11	61828.26	TRY	927.42	completed	\N	2025-04-28 02:59:13+00
679	454	51	57.37	GBP	1.43	completed	\N	2025-04-28 06:05:53+00
680	215	42	8.55	GBP	0.19	completed	\N	2025-04-28 07:15:51+00
681	215	10	84.60	GBP	1.52	completed	\N	2025-04-28 07:25:20+00
682	1	26	10030.77	TRY	160.49	completed	\N	2025-04-28 23:11:37+00
683	267	5	58.14	USD	0.70	completed	\N	2025-04-29 03:06:35+00
684	454	6	45.57	GBP	0.00	refunded	\N	2025-04-29 05:21:48+00
685	522	42	20.18	EUR	0.44	completed	\N	2025-04-29 06:59:21+00
686	509	6	57.51	EUR	1.04	completed	\N	2025-04-29 07:15:02+00
687	78	21	27.39	EUR	0.27	completed	\N	2025-04-30 00:02:36+00
688	328	2	20.83	EUR	0.25	completed	\N	2025-04-30 07:25:09+00
689	64	56	1075.99	TRY	16.14	completed	\N	2025-04-30 11:37:42+00
690	489	43	10.86	GBP	0.24	completed	\N	2025-04-30 16:30:20+00
691	29	9	25.61	EUR	0.46	completed	\N	2025-04-30 17:03:39+00
692	174	1	36.85	USD	0.44	completed	\N	2025-04-30 17:23:56+00
693	348	32	25.10	USD	0.50	completed	\N	2025-04-30 17:31:41+00
694	120	27	473.00	EUR	7.57	completed	\N	2025-05-01 00:27:33+00
695	569	26	189.18	EUR	3.03	completed	\N	2025-05-01 00:56:22+00
696	245	41	16.46	USD	0.36	completed	\N	2025-05-01 01:38:14+00
697	156	38	2366.64	TRY	18.93	completed	\N	2025-05-01 01:47:57+00
698	146	1	44.49	EUR	0.53	completed	\N	2025-05-01 16:52:08+00
699	400	48	341.16	USD	4.09	completed	\N	2025-05-01 19:07:04+00
700	402	47	1836.50	TRY	22.04	completed	\N	2025-05-01 20:19:45+00
701	334	41	11.52	USD	0.25	completed	\N	2025-05-02 01:30:55+00
702	35	41	20.32	EUR	0.45	completed	\N	2025-05-02 02:07:06+00
703	18	11	22494.40	TRY	337.42	completed	\N	2025-05-02 11:20:25+00
704	195	10	27.23	EUR	0.49	completed	\N	2025-05-02 13:22:29+00
705	365	18	313.78	EUR	6.28	completed	\N	2025-05-02 13:28:56+00
706	468	31	119.32	USD	2.39	completed	\N	2025-05-02 16:42:01+00
707	194	7	39.14	USD	0.70	completed	\N	2025-05-02 21:44:39+00
708	8	53	5604.41	TRY	140.11	completed	\N	2025-05-03 10:42:08+00
709	69	41	587.76	TRY	12.93	completed	\N	2025-05-03 13:59:28+00
710	28	18	311.84	USD	6.24	completed	\N	2025-05-03 15:56:14+00
711	81	46	162.85	USD	1.95	completed	\N	2025-05-03 19:05:56+00
712	278	21	73.62	USD	0.74	completed	\N	2025-05-03 20:03:23+00
713	388	35	154.68	USD	3.09	completed	\N	2025-05-03 21:22:58+00
714	407	34	61.44	USD	1.23	completed	\N	2025-05-04 08:02:44+00
715	8	18	11592.44	TRY	231.85	completed	\N	2025-05-04 14:00:00+00
716	215	56	9.69	GBP	0.15	completed	\N	2025-05-04 18:38:25+00
717	364	3	27.44	EUR	0.33	completed	\N	2025-05-04 23:38:24+00
718	381	10	716.98	TRY	12.91	completed	\N	2025-05-04 23:43:47+00
719	394	1	31.64	EUR	0.38	completed	\N	2025-05-04 23:51:31+00
720	365	44	16.31	EUR	0.36	completed	\N	2025-05-05 09:56:21+00
721	580	52	35.56	GBP	0.89	completed	\N	2025-05-05 10:50:18+00
722	411	37	59.69	EUR	0.48	completed	\N	2025-05-05 14:03:29+00
723	205	2	25.30	USD	0.30	completed	\N	2025-05-05 16:49:38+00
724	258	6	21.72	USD	0.39	completed	\N	2025-05-05 16:55:35+00
725	1	17	24381.49	TRY	487.63	completed	\N	2025-05-06 02:29:04+00
726	459	41	552.76	TRY	12.16	completed	\N	2025-05-06 05:03:35+00
727	361	1	72.45	GBP	0.87	completed	\N	2025-05-06 06:00:50+00
728	315	17	738.13	GBP	14.76	completed	\N	2025-05-06 07:42:16+00
729	547	24	81.47	USD	0.81	completed	\N	2025-05-06 08:03:37+00
730	73	31	1334.53	TRY	26.69	completed	\N	2025-05-06 12:38:39+00
731	396	5	17.74	GBP	0.21	completed	\N	2025-05-06 23:55:11+00
732	337	22	61.12	USD	0.61	completed	\N	2025-05-07 01:52:54+00
733	96	1	62.94	USD	0.76	completed	\N	2025-05-07 06:00:22+00
734	116	46	461.28	USD	5.54	completed	\N	2025-05-07 12:10:21+00
735	330	20	394.97	GBP	7.90	completed	\N	2025-05-07 14:44:23+00
736	461	36	78.09	USD	0.62	completed	\N	2025-05-07 17:49:16+00
737	209	5	1066.89	TRY	12.80	completed	\N	2025-05-07 21:16:51+00
738	510	33	87.28	USD	1.75	completed	\N	2025-05-07 22:16:16+00
739	111	9	41.93	USD	0.75	completed	\N	2025-05-08 00:27:54+00
740	410	3	23.96	GBP	0.29	completed	\N	2025-05-08 06:10:03+00
741	224	6	1157.32	TRY	20.83	completed	\N	2025-05-08 06:31:53+00
742	374	51	6741.64	TRY	168.54	completed	\N	2025-05-08 16:09:26+00
743	135	6	16.96	USD	0.31	completed	\N	2025-05-08 17:32:25+00
744	510	21	75.84	USD	0.76	completed	\N	2025-05-08 17:53:05+00
745	58	2	28.39	GBP	0.34	completed	\N	2025-05-09 04:03:03+00
746	420	44	12.51	EUR	0.28	completed	\N	2025-05-09 05:01:25+00
747	75	37	5598.39	TRY	44.79	completed	\N	2025-05-09 05:48:13+00
748	83	50	71.70	EUR	0.86	completed	\N	2025-05-09 05:56:56+00
749	2	60	11.31	EUR	0.17	completed	\N	2025-05-09 11:44:19+00
750	249	1	109.69	USD	1.32	completed	\N	2025-05-09 13:53:51+00
751	33	21	51.38	EUR	0.51	completed	\N	2025-05-09 15:40:08+00
752	334	2	42.32	USD	0.51	completed	\N	2025-05-10 01:56:21+00
753	537	19	49.38	EUR	0.99	completed	\N	2025-05-10 02:58:15+00
754	308	8	24.41	USD	0.44	completed	\N	2025-05-10 03:31:44+00
755	393	17	185.46	EUR	3.71	completed	\N	2025-05-10 05:30:45+00
756	321	13	177.01	EUR	2.66	completed	\N	2025-05-10 07:15:53+00
757	96	9	67.27	USD	1.21	completed	\N	2025-05-10 07:59:10+00
758	170	22	44.82	USD	0.45	completed	\N	2025-05-10 17:33:31+00
759	76	31	7181.06	TRY	143.62	completed	\N	2025-05-11 00:48:32+00
760	331	10	22.00	USD	0.40	completed	\N	2025-05-11 16:14:54+00
761	163	37	5164.74	TRY	41.32	completed	\N	2025-05-11 19:25:23+00
762	57	33	144.25	GBP	2.89	completed	\N	2025-05-11 20:58:28+00
763	251	52	63.38	USD	1.58	completed	\N	2025-05-11 23:01:39+00
764	478	8	21.80	EUR	0.39	completed	\N	2025-05-12 00:00:04+00
765	498	42	24.33	USD	0.54	completed	\N	2025-05-12 02:34:15+00
766	257	41	482.09	TRY	10.61	completed	\N	2025-05-12 15:54:22+00
767	507	24	1498.23	TRY	14.98	completed	\N	2025-05-12 16:01:38+00
768	338	11	434.91	EUR	6.52	completed	\N	2025-05-12 16:13:58+00
769	532	1	158.70	GBP	1.90	completed	\N	2025-05-12 20:35:13+00
770	68	3	36.01	EUR	0.43	completed	\N	2025-05-12 23:56:25+00
771	47	46	104.11	USD	1.25	completed	\N	2025-05-13 07:17:27+00
772	49	52	187.76	USD	4.69	completed	\N	2025-05-13 13:45:38+00
773	335	28	146.39	EUR	2.34	completed	\N	2025-05-13 13:45:53+00
774	246	1	53.43	EUR	0.64	completed	\N	2025-05-13 18:31:46+00
775	185	40	4391.53	TRY	35.13	completed	\N	2025-05-13 19:15:20+00
776	82	33	72.51	EUR	1.45	completed	\N	2025-05-13 22:21:55+00
777	510	9	31.61	USD	0.57	completed	\N	2025-05-13 23:08:17+00
778	537	34	87.53	EUR	1.75	completed	\N	2025-05-13 23:17:44+00
779	323	46	349.35	EUR	4.19	completed	\N	2025-05-14 01:02:03+00
780	576	17	92226.98	TRY	0.00	failed	fraud_suspected	2025-05-14 01:29:56+00
781	337	8	27.59	USD	0.50	completed	\N	2025-05-14 08:32:00+00
782	81	26	165.05	USD	2.64	completed	\N	2025-05-14 11:30:27+00
783	563	57	40.41	USD	0.61	completed	\N	2025-05-14 22:16:13+00
784	564	46	67.39	EUR	0.81	completed	\N	2025-05-15 11:48:28+00
785	319	20	432.86	EUR	8.66	completed	\N	2025-05-16 04:39:09+00
786	2	2	64.48	EUR	0.77	completed	\N	2025-05-16 04:42:55+00
787	202	42	7.13	EUR	0.16	completed	\N	2025-05-16 08:28:28+00
788	3	7	9.74	EUR	0.00	refunded	\N	2025-05-16 09:40:37+00
789	388	21	142.20	USD	1.42	completed	\N	2025-05-16 19:21:06+00
790	514	4	1890.77	TRY	22.69	completed	\N	2025-05-16 22:10:23+00
791	158	6	17.74	USD	0.32	completed	\N	2025-05-17 07:12:55+00
792	169	56	16.65	GBP	0.25	completed	\N	2025-05-17 08:13:01+00
793	392	16	225.24	USD	4.50	completed	\N	2025-05-17 15:28:00+00
794	34	6	35.40	USD	0.64	completed	\N	2025-05-17 16:39:28+00
795	81	51	82.06	USD	2.05	completed	\N	2025-05-17 17:23:19+00
796	35	8	61.04	EUR	1.10	completed	\N	2025-05-17 17:26:18+00
797	58	39	55.82	GBP	0.45	completed	\N	2025-05-18 01:49:14+00
798	449	43	390.90	TRY	8.60	completed	\N	2025-05-18 13:38:32+00
799	237	49	82.91	EUR	0.99	completed	\N	2025-05-18 23:19:13+00
800	569	2	28.25	EUR	0.34	completed	\N	2025-05-19 02:42:16+00
801	404	1	3885.30	TRY	46.62	completed	\N	2025-05-19 05:24:17+00
802	257	6	381.12	TRY	6.86	completed	\N	2025-05-19 06:10:04+00
803	396	46	280.54	GBP	3.37	completed	\N	2025-05-19 06:38:03+00
804	116	36	74.32	USD	0.59	completed	\N	2025-05-19 07:30:27+00
805	361	36	129.85	GBP	1.04	completed	\N	2025-05-19 16:35:27+00
806	317	1	132.46	USD	1.59	completed	\N	2025-05-19 17:16:29+00
807	450	31	2428.62	TRY	48.57	completed	\N	2025-05-19 18:39:12+00
808	105	27	511.73	EUR	8.19	completed	\N	2025-05-19 19:19:01+00
809	327	56	372.30	TRY	5.58	completed	\N	2025-05-20 01:21:04+00
810	459	36	4606.97	TRY	36.86	completed	\N	2025-05-20 01:54:45+00
811	394	44	11.24	EUR	0.25	completed	\N	2025-05-20 11:04:56+00
812	544	2	61.48	EUR	0.74	completed	\N	2025-05-20 15:15:28+00
813	382	26	903.90	GBP	14.46	completed	\N	2025-05-20 15:26:33+00
814	544	22	59.31	EUR	0.00	failed	card_declined	2025-05-20 16:40:38+00
815	43	21	36.71	USD	0.37	completed	\N	2025-05-20 20:02:47+00
816	564	6	27.63	EUR	0.50	completed	\N	2025-05-20 23:27:42+00
817	143	12	307.33	GBP	4.61	completed	\N	2025-05-21 02:09:16+00
818	507	23	2405.36	TRY	24.05	completed	\N	2025-05-21 04:19:51+00
819	388	45	37.42	USD	0.82	completed	\N	2025-05-21 07:59:38+00
820	18	48	1819.14	TRY	21.83	completed	\N	2025-05-21 10:56:54+00
821	163	37	3525.71	TRY	28.21	completed	\N	2025-05-21 12:02:18+00
822	492	31	1480.52	TRY	29.61	completed	\N	2025-05-21 15:13:42+00
823	580	31	22.40	GBP	0.45	completed	\N	2025-05-21 17:36:37+00
824	101	33	57.91	EUR	1.16	completed	\N	2025-05-21 20:45:57+00
825	66	11	1586.19	EUR	23.79	completed	\N	2025-05-21 20:50:02+00
826	88	12	583.73	EUR	8.76	completed	\N	2025-05-21 21:59:27+00
827	586	37	60.34	USD	0.48	completed	\N	2025-05-21 22:12:53+00
828	116	1	39.09	USD	0.47	completed	\N	2025-05-22 02:03:20+00
829	349	27	6872.38	TRY	0.00	failed	card_declined	2025-05-22 05:11:09+00
830	457	4	41.96	GBP	0.50	completed	\N	2025-05-22 06:16:26+00
831	178	7	53.44	EUR	0.96	completed	\N	2025-05-22 20:43:36+00
832	430	1	3910.75	TRY	46.93	completed	\N	2025-05-23 06:23:40+00
833	320	52	259.54	USD	6.49	completed	\N	2025-05-23 06:45:22+00
834	381	58	909.09	TRY	13.64	completed	\N	2025-05-23 10:40:11+00
835	175	35	194.37	USD	3.89	completed	\N	2025-05-23 13:40:09+00
836	348	12	168.86	USD	2.53	completed	\N	2025-05-23 14:44:37+00
837	8	54	1479.62	TRY	36.99	completed	\N	2025-05-23 18:06:10+00
838	204	32	12.47	EUR	0.25	completed	\N	2025-05-23 21:11:49+00
839	444	56	579.05	TRY	8.69	completed	\N	2025-05-23 22:17:25+00
840	308	57	18.24	USD	0.27	completed	\N	2025-05-24 01:01:10+00
841	56	4	24.22	USD	0.29	completed	\N	2025-05-24 04:47:10+00
842	81	9	86.23	USD	1.55	completed	\N	2025-05-24 05:39:21+00
843	350	28	317.45	USD	5.08	completed	\N	2025-05-24 06:51:18+00
844	208	14	627.29	USD	9.41	completed	\N	2025-05-24 09:58:12+00
845	71	34	224.15	USD	4.48	completed	\N	2025-05-24 10:48:53+00
846	504	1	27.97	EUR	0.34	completed	\N	2025-05-24 17:19:56+00
847	398	41	15.84	EUR	0.35	completed	\N	2025-05-24 18:20:07+00
848	304	4	56.14	USD	0.67	completed	\N	2025-05-24 20:44:53+00
849	455	16	657.46	EUR	13.15	completed	\N	2025-05-24 21:52:24+00
850	5	2	3279.10	TRY	39.35	completed	\N	2025-05-25 01:33:09+00
851	459	31	6898.89	TRY	137.98	completed	\N	2025-05-25 04:47:31+00
852	399	36	119.95	EUR	0.96	completed	\N	2025-05-25 04:49:52+00
853	235	22	46.22	USD	0.46	completed	\N	2025-05-25 06:33:52+00
854	361	12	888.60	GBP	13.33	completed	\N	2025-05-25 09:03:03+00
855	17	46	115.71	EUR	0.00	failed	insufficient_funds	2025-05-25 17:25:43+00
856	8	37	11092.97	TRY	88.74	completed	\N	2025-05-25 18:02:46+00
857	181	5	21.87	GBP	0.26	completed	\N	2025-05-25 22:35:24+00
858	321	52	24.20	EUR	0.61	completed	\N	2025-05-26 00:26:43+00
859	142	33	12.38	USD	0.25	completed	\N	2025-05-26 10:05:20+00
860	82	56	25.80	EUR	0.39	completed	\N	2025-05-26 14:01:20+00
861	190	17	4432.43	TRY	88.65	completed	\N	2025-05-26 16:02:34+00
862	396	27	294.49	GBP	4.71	completed	\N	2025-05-26 21:33:43+00
863	254	13	14880.64	TRY	223.21	completed	\N	2025-05-27 06:19:06+00
864	324	21	41.31	USD	0.41	completed	\N	2025-05-27 07:50:24+00
865	175	36	66.86	USD	0.53	completed	\N	2025-05-27 09:41:27+00
866	461	10	22.11	USD	0.40	completed	\N	2025-05-27 16:36:37+00
867	115	1	3632.69	TRY	43.59	completed	\N	2025-05-28 04:13:22+00
868	121	47	100.72	EUR	1.21	completed	\N	2025-05-28 05:06:30+00
869	569	1	21.41	EUR	0.26	completed	\N	2025-05-28 08:51:00+00
870	319	51	83.91	EUR	2.10	completed	\N	2025-05-28 08:52:36+00
871	411	8	109.22	EUR	1.97	completed	\N	2025-05-28 11:49:57+00
872	163	59	638.03	TRY	9.57	completed	\N	2025-05-28 15:16:29+00
873	371	6	29.78	EUR	0.54	completed	\N	2025-05-28 15:40:03+00
874	321	12	836.48	EUR	12.55	completed	\N	2025-05-28 16:12:23+00
875	26	22	98.48	USD	0.98	completed	\N	2025-05-28 20:50:32+00
876	152	10	11.71	GBP	0.21	completed	\N	2025-05-28 22:06:20+00
877	372	6	2282.93	TRY	41.09	completed	\N	2025-05-29 02:53:42+00
878	320	36	326.68	USD	2.61	completed	\N	2025-05-29 03:46:14+00
879	569	3	104.84	EUR	1.26	completed	\N	2025-05-29 07:03:24+00
880	194	16	109.16	USD	2.18	completed	\N	2025-05-29 07:11:40+00
881	26	56	52.61	USD	0.79	completed	\N	2025-05-29 12:52:19+00
882	57	6	71.47	GBP	1.29	completed	\N	2025-05-30 01:42:31+00
883	278	2	119.50	USD	1.43	completed	\N	2025-05-30 10:17:04+00
884	381	6	1315.05	TRY	23.67	completed	\N	2025-05-30 16:57:04+00
885	509	1	56.60	EUR	0.68	completed	\N	2025-05-30 20:59:11+00
886	463	6	49.74	GBP	0.90	completed	\N	2025-05-30 21:20:32+00
887	99	56	228.71	TRY	3.43	completed	\N	2025-05-30 21:39:55+00
888	451	31	28.69	USD	0.57	completed	\N	2025-05-31 01:44:58+00
889	117	31	208.36	EUR	4.17	completed	\N	2025-05-31 02:12:51+00
890	49	25	74.18	USD	0.74	completed	\N	2025-05-31 04:00:23+00
891	337	37	72.52	USD	0.58	completed	\N	2025-05-31 07:30:01+00
892	421	36	117.86	USD	0.94	completed	\N	2025-05-31 14:25:06+00
893	193	36	4337.52	TRY	34.70	completed	\N	2025-05-31 15:09:04+00
894	117	32	33.67	EUR	0.67	completed	\N	2025-05-31 20:54:22+00
895	120	1	35.31	EUR	0.42	completed	\N	2025-05-31 21:20:06+00
896	174	32	35.31	USD	0.71	completed	\N	2025-06-01 05:30:25+00
897	158	6	21.66	USD	0.39	completed	\N	2025-06-01 07:11:06+00
898	156	37	2993.74	TRY	23.95	completed	\N	2025-06-01 09:13:21+00
899	320	4	130.11	USD	1.56	completed	\N	2025-06-01 14:53:06+00
900	11	10	31.18	USD	0.56	completed	\N	2025-06-01 15:29:39+00
901	315	3	71.54	GBP	0.86	completed	\N	2025-06-01 22:03:35+00
902	173	1	37.42	EUR	0.45	completed	\N	2025-06-01 23:41:57+00
903	364	18	269.90	EUR	5.40	completed	\N	2025-06-02 14:55:52+00
904	336	56	850.48	TRY	12.76	completed	\N	2025-06-02 18:58:46+00
905	412	17	931.18	GBP	0.00	failed	insufficient_funds	2025-06-02 20:16:56+00
906	210	59	20.95	USD	0.31	completed	\N	2025-06-02 21:35:23+00
907	361	51	82.92	GBP	2.07	completed	\N	2025-06-02 22:20:54+00
908	433	58	27.20	EUR	0.41	completed	\N	2025-06-02 23:58:32+00
909	585	1	41.34	GBP	0.50	completed	\N	2025-06-03 00:51:32+00
910	315	48	203.67	GBP	2.44	completed	\N	2025-06-03 04:37:16+00
911	392	8	25.73	USD	0.46	completed	\N	2025-06-03 07:00:55+00
912	412	11	1921.61	GBP	0.00	failed	insufficient_funds	2025-06-03 12:33:45+00
913	375	11	505.93	USD	7.59	completed	\N	2025-06-03 14:16:14+00
914	581	26	189.76	USD	3.04	completed	\N	2025-06-03 14:26:15+00
915	5	57	440.63	TRY	6.61	completed	\N	2025-06-03 20:50:09+00
916	89	33	3289.35	TRY	65.79	completed	\N	2025-06-04 01:15:46+00
917	409	21	22.40	EUR	0.22	completed	\N	2025-06-04 10:28:35+00
918	576	30	47733.97	TRY	0.00	failed	card_declined	2025-06-04 14:54:00+00
919	327	51	5406.66	TRY	135.17	completed	\N	2025-06-04 17:23:42+00
920	454	37	101.86	GBP	0.81	completed	\N	2025-06-04 20:05:15+00
921	327	1	656.12	TRY	7.87	completed	\N	2025-06-04 22:43:39+00
922	213	10	982.41	TRY	17.68	completed	\N	2025-06-05 01:30:10+00
923	399	41	7.76	EUR	0.17	completed	\N	2025-06-05 04:00:42+00
924	135	10	72.78	USD	1.31	completed	\N	2025-06-05 07:01:12+00
925	349	31	5778.12	TRY	115.56	completed	\N	2025-06-05 07:06:43+00
926	156	52	3746.43	TRY	93.66	completed	\N	2025-06-05 10:45:34+00
927	421	57	24.50	USD	0.37	completed	\N	2025-06-05 18:03:11+00
928	306	53	52.92	GBP	1.32	completed	\N	2025-06-06 02:51:18+00
929	38	43	9.94	GBP	0.22	completed	\N	2025-06-06 06:39:48+00
930	576	6	2740.48	TRY	49.33	completed	\N	2025-06-06 15:42:33+00
931	430	47	1532.36	TRY	18.39	completed	\N	2025-06-07 02:54:26+00
932	174	2	20.14	USD	0.24	completed	\N	2025-06-07 03:34:03+00
933	505	7	977.68	TRY	17.60	completed	\N	2025-06-07 04:08:54+00
934	399	38	120.65	EUR	0.97	completed	\N	2025-06-07 05:09:44+00
935	478	21	75.62	EUR	0.76	completed	\N	2025-06-07 11:50:17+00
936	135	11	1045.56	USD	0.00	failed	card_declined	2025-06-07 12:21:48+00
937	18	9	1532.96	TRY	27.59	completed	\N	2025-06-07 12:54:59+00
938	349	42	934.28	TRY	20.55	completed	\N	2025-06-07 17:14:25+00
939	294	3	39.19	USD	0.47	completed	\N	2025-06-07 20:06:53+00
940	557	7	31.55	USD	0.57	completed	\N	2025-06-07 23:03:04+00
941	228	23	1887.40	TRY	18.87	completed	\N	2025-06-08 03:23:22+00
942	393	33	140.17	EUR	2.80	completed	\N	2025-06-08 07:00:55+00
943	96	7	17.03	USD	0.31	completed	\N	2025-06-08 07:24:57+00
944	411	1	19.14	EUR	0.23	completed	\N	2025-06-08 16:28:03+00
945	114	37	226.93	EUR	1.82	completed	\N	2025-06-08 16:48:13+00
946	278	43	33.31	USD	0.73	completed	\N	2025-06-08 21:04:19+00
947	101	21	41.69	EUR	0.42	completed	\N	2025-06-08 21:34:58+00
948	228	21	2161.77	TRY	21.62	completed	\N	2025-06-08 21:50:01+00
949	330	58	18.54	GBP	0.28	completed	\N	2025-06-09 05:33:46+00
950	204	52	30.12	EUR	0.75	completed	\N	2025-06-09 12:37:46+00
951	506	46	238.09	USD	2.86	completed	\N	2025-06-09 13:53:54+00
952	510	36	117.01	USD	0.94	completed	\N	2025-06-09 18:23:54+00
953	188	8	60.73	EUR	0.00	failed	limit_exceeded	2025-06-10 03:38:34+00
954	571	36	90.82	EUR	0.73	completed	\N	2025-06-10 12:07:49+00
955	393	6	38.13	EUR	0.69	completed	\N	2025-06-10 16:00:58+00
956	193	13	4828.28	TRY	72.42	completed	\N	2025-06-10 20:25:59+00
957	321	56	22.18	EUR	0.33	completed	\N	2025-06-11 03:34:46+00
958	327	7	1459.83	TRY	26.28	completed	\N	2025-06-11 03:46:39+00
959	273	44	311.71	TRY	6.86	completed	\N	2025-06-11 08:39:43+00
960	267	33	88.73	USD	1.77	completed	\N	2025-06-11 10:40:03+00
961	569	7	17.38	EUR	0.31	completed	\N	2025-06-11 15:34:03+00
962	355	17	13849.23	TRY	276.98	completed	\N	2025-06-12 02:42:15+00
963	18	1	1385.83	TRY	16.63	completed	\N	2025-06-12 03:42:52+00
964	135	26	3937.90	USD	0.00	failed	insufficient_funds	2025-06-12 04:32:14+00
965	478	43	24.22	EUR	0.53	completed	\N	2025-06-12 10:27:23+00
966	267	16	350.32	USD	7.01	completed	\N	2025-06-12 13:14:48+00
967	74	42	13.65	EUR	0.30	completed	\N	2025-06-12 17:28:33+00
968	135	24	63.27	USD	0.63	completed	\N	2025-06-12 17:41:07+00
969	323	2	50.93	EUR	0.61	completed	\N	2025-06-12 18:04:02+00
970	302	41	20.50	EUR	0.45	completed	\N	2025-06-12 18:08:36+00
971	249	37	69.12	USD	0.55	completed	\N	2025-06-12 21:18:03+00
972	95	21	57.46	EUR	0.57	completed	\N	2025-06-12 21:38:23+00
973	297	7	1024.02	TRY	18.43	completed	\N	2025-06-13 04:14:27+00
974	81	32	230.71	USD	0.00	refunded	\N	2025-06-13 05:27:13+00
975	316	8	48.83	EUR	0.88	completed	\N	2025-06-13 05:30:49+00
976	15	16	205.08	USD	4.10	completed	\N	2025-06-13 15:26:40+00
977	357	7	869.70	TRY	15.65	completed	\N	2025-06-13 15:47:49+00
978	514	51	1131.11	TRY	28.28	completed	\N	2025-06-13 20:29:21+00
979	507	6	1140.42	TRY	20.53	completed	\N	2025-06-13 20:44:06+00
980	321	31	70.52	EUR	0.00	refunded	\N	2025-06-13 23:50:28+00
981	14	12	521.73	EUR	7.83	completed	\N	2025-06-14 11:36:43+00
982	134	6	1243.37	TRY	22.38	completed	\N	2025-06-14 14:52:53+00
983	135	36	66.35	USD	0.53	completed	\N	2025-06-14 17:52:09+00
984	510	1	38.81	USD	0.47	completed	\N	2025-06-14 19:27:10+00
985	477	1	34.58	USD	0.41	completed	\N	2025-06-14 20:06:39+00
986	491	6	1476.55	TRY	26.58	completed	\N	2025-06-14 21:54:52+00
987	64	55	2171.93	TRY	54.30	completed	\N	2025-06-14 21:55:24+00
988	409	1	13.08	EUR	0.16	completed	\N	2025-06-14 22:22:38+00
989	350	60	27.48	USD	0.41	completed	\N	2025-06-14 23:21:51+00
990	498	46	462.13	USD	5.55	completed	\N	2025-06-15 07:18:32+00
991	394	3	25.96	EUR	0.31	completed	\N	2025-06-15 11:47:57+00
992	57	7	17.49	GBP	0.31	completed	\N	2025-06-15 15:06:29+00
993	421	31	97.19	USD	1.94	completed	\N	2025-06-15 15:41:55+00
994	398	54	241.88	EUR	6.05	completed	\N	2025-06-15 17:47:17+00
995	381	10	1898.98	TRY	34.18	completed	\N	2025-06-16 04:27:53+00
996	200	6	23.91	USD	0.43	completed	\N	2025-06-16 05:22:20+00
997	569	27	234.53	EUR	3.75	completed	\N	2025-06-16 08:55:24+00
998	412	10	62.20	GBP	1.12	completed	\N	2025-06-16 09:13:59+00
999	285	21	77.54	GBP	0.78	completed	\N	2025-06-16 17:42:57+00
1000	119	22	55.77	EUR	0.56	completed	\N	2025-06-16 18:32:58+00
1001	321	26	1243.29	EUR	0.00	failed	card_declined	2025-06-16 20:07:17+00
1002	101	44	14.68	EUR	0.32	completed	\N	2025-06-16 21:26:35+00
1003	278	41	20.58	USD	0.45	completed	\N	2025-06-16 21:47:00+00
1004	147	7	48.13	USD	0.87	completed	\N	2025-06-17 00:46:52+00
1005	142	41	13.30	USD	0.29	completed	\N	2025-06-17 03:32:33+00
1006	163	37	4253.09	TRY	34.02	completed	\N	2025-06-17 04:39:52+00
1007	285	42	17.17	GBP	0.38	completed	\N	2025-06-17 06:09:38+00
1008	130	51	6773.46	TRY	0.00	refunded	\N	2025-06-17 10:25:50+00
1009	580	34	73.24	GBP	1.46	completed	\N	2025-06-17 10:46:14+00
1010	5	50	4938.21	TRY	59.26	completed	\N	2025-06-17 17:54:45+00
1011	280	7	55.94	EUR	1.01	completed	\N	2025-06-17 18:47:35+00
1012	81	52	106.83	USD	2.67	completed	\N	2025-06-17 19:08:04+00
1013	297	45	345.41	TRY	7.60	completed	\N	2025-06-17 19:32:51+00
1014	85	7	1529.87	TRY	0.00	refunded	\N	2025-06-18 01:13:31+00
1015	187	45	8.25	USD	0.18	completed	\N	2025-06-18 01:49:58+00
1016	150	52	1870.73	TRY	46.77	completed	\N	2025-06-18 02:26:47+00
1017	546	38	148.23	USD	1.19	completed	\N	2025-06-18 06:37:58+00
1018	419	59	14.51	EUR	0.22	completed	\N	2025-06-18 09:42:57+00
1019	82	55	166.69	EUR	4.17	completed	\N	2025-06-18 13:15:59+00
1020	543	7	104.32	USD	1.88	completed	\N	2025-06-18 15:44:02+00
1021	163	3	1516.74	TRY	0.00	failed	limit_exceeded	2025-06-18 16:48:03+00
1022	517	1	31.59	USD	0.38	completed	\N	2025-06-18 17:36:36+00
1023	232	1	25.45	USD	0.31	completed	\N	2025-06-18 18:19:09+00
1024	251	39	53.37	USD	0.43	completed	\N	2025-06-18 22:00:07+00
1025	396	7	35.03	GBP	0.63	completed	\N	2025-06-19 01:58:17+00
1026	335	27	552.39	EUR	0.00	failed	insufficient_funds	2025-06-19 02:48:42+00
1027	196	2	56.18	GBP	0.67	completed	\N	2025-06-19 06:42:39+00
1028	182	7	31.95	GBP	0.58	completed	\N	2025-06-19 06:50:47+00
1029	213	10	1618.96	TRY	29.14	completed	\N	2025-06-19 12:55:46+00
1030	446	21	40.83	USD	0.41	completed	\N	2025-06-19 13:56:59+00
1031	311	7	25.81	USD	0.46	completed	\N	2025-06-19 15:03:37+00
1032	101	23	42.40	EUR	0.42	completed	\N	2025-06-19 15:23:54+00
1033	324	2	30.38	USD	0.36	completed	\N	2025-06-19 16:17:53+00
1034	361	55	55.85	GBP	1.40	completed	\N	2025-06-19 18:49:45+00
1035	366	13	855.23	USD	12.83	completed	\N	2025-06-19 22:34:06+00
1036	134	41	673.22	TRY	14.81	completed	\N	2025-06-20 05:42:07+00
1037	181	8	22.17	GBP	0.40	completed	\N	2025-06-20 11:13:19+00
1038	238	37	127.86	USD	1.02	completed	\N	2025-06-20 13:40:04+00
1039	65	9	51.93	USD	0.93	completed	\N	2025-06-20 14:42:54+00
1040	69	57	959.94	TRY	14.40	completed	\N	2025-06-21 03:08:29+00
1041	503	56	8.93	USD	0.13	completed	\N	2025-06-21 08:16:52+00
1042	547	41	13.44	USD	0.30	completed	\N	2025-06-21 09:07:35+00
1043	470	31	37.39	USD	0.75	completed	\N	2025-06-21 09:48:34+00
1044	83	7	37.15	EUR	0.67	completed	\N	2025-06-21 19:11:18+00
1045	106	27	388.20	USD	6.21	completed	\N	2025-06-21 21:53:28+00
1046	576	2	2635.57	TRY	31.63	completed	\N	2025-06-21 22:22:16+00
1047	349	56	651.54	TRY	9.77	completed	\N	2025-06-21 22:32:28+00
1048	467	56	1702.55	TRY	25.54	completed	\N	2025-06-22 03:31:17+00
1049	490	15	2961.89	USD	0.00	failed	limit_exceeded	2025-06-22 14:06:30+00
1050	280	12	1253.98	EUR	18.81	completed	\N	2025-06-22 16:27:45+00
1051	245	42	14.97	USD	0.33	completed	\N	2025-06-22 18:10:18+00
1052	400	4	41.31	USD	0.50	completed	\N	2025-06-22 21:53:34+00
1053	324	14	583.62	USD	8.75	completed	\N	2025-06-23 01:59:48+00
1054	379	6	82.05	USD	1.48	completed	\N	2025-06-23 07:12:20+00
1055	537	56	50.19	EUR	0.75	completed	\N	2025-06-23 08:26:36+00
1056	96	24	24.96	USD	0.25	completed	\N	2025-06-23 08:58:54+00
1057	383	9	36.57	USD	0.66	completed	\N	2025-06-23 09:39:26+00
1058	324	47	124.21	USD	1.49	completed	\N	2025-06-23 20:53:47+00
1059	116	20	518.49	USD	10.37	completed	\N	2025-06-23 22:06:18+00
1060	193	21	2157.29	TRY	21.57	completed	\N	2025-06-24 05:24:43+00
1061	190	14	5132.81	TRY	76.99	completed	\N	2025-06-24 07:51:17+00
1062	396	14	236.99	GBP	0.00	failed	card_declined	2025-06-24 14:54:01+00
1063	468	13	381.23	USD	5.72	completed	\N	2025-06-24 16:02:58+00
1064	467	38	5888.28	TRY	47.11	completed	\N	2025-06-25 00:28:13+00
1065	181	56	9.36	GBP	0.14	completed	\N	2025-06-25 01:22:52+00
1066	2	49	235.19	EUR	2.82	completed	\N	2025-06-25 05:35:23+00
1067	392	22	71.29	USD	0.71	completed	\N	2025-06-25 05:38:48+00
1068	16	4	23.74	USD	0.28	completed	\N	2025-06-25 10:31:07+00
1069	187	41	18.66	USD	0.41	completed	\N	2025-06-25 13:32:32+00
1070	361	19	485.21	GBP	0.00	failed	card_declined	2025-06-25 16:08:55+00
1071	357	2	1509.88	TRY	18.12	completed	\N	2025-06-25 16:26:31+00
1072	235	7	35.24	USD	0.63	completed	\N	2025-06-26 02:49:11+00
1073	469	31	78.02	USD	1.56	completed	\N	2025-06-26 04:42:54+00
1074	114	20	407.79	EUR	8.16	completed	\N	2025-06-26 06:01:11+00
1075	507	39	1455.18	TRY	11.64	completed	\N	2025-06-26 17:55:48+00
1076	504	7	17.29	EUR	0.31	completed	\N	2025-06-26 18:45:24+00
1077	76	2	477.14	TRY	5.73	completed	\N	2025-06-26 23:01:00+00
1078	143	57	18.96	GBP	0.28	completed	\N	2025-06-27 09:19:15+00
1079	398	36	51.54	EUR	0.41	completed	\N	2025-06-27 18:41:26+00
1080	470	26	430.72	USD	6.89	completed	\N	2025-06-27 19:52:07+00
1081	80	21	91.44	USD	0.91	completed	\N	2025-06-27 19:53:14+00
1082	571	22	74.92	EUR	0.75	completed	\N	2025-06-28 00:11:26+00
1083	195	6	35.33	EUR	0.64	completed	\N	2025-06-28 09:44:18+00
1084	76	6	2887.21	TRY	51.97	completed	\N	2025-06-28 14:22:54+00
1085	543	32	120.85	USD	2.42	completed	\N	2025-06-28 15:45:01+00
1086	523	38	376.03	EUR	3.01	completed	\N	2025-06-28 20:47:21+00
1087	521	37	100.60	USD	0.80	completed	\N	2025-06-29 04:28:00+00
1088	170	41	15.42	USD	0.34	completed	\N	2025-06-29 04:37:49+00
1089	320	43	28.00	USD	0.62	completed	\N	2025-06-29 04:53:24+00
1090	461	44	25.08	USD	0.55	completed	\N	2025-06-29 10:12:29+00
1091	514	30	10219.96	TRY	163.52	completed	\N	2025-06-29 17:30:01+00
1092	559	6	1724.92	TRY	0.00	refunded	\N	2025-06-29 18:36:00+00
1093	559	16	23788.93	TRY	475.78	completed	\N	2025-06-29 19:31:00+00
1094	559	19	10740.53	TRY	214.81	completed	\N	2025-06-29 21:17:27+00
1095	547	1	65.28	USD	0.78	completed	\N	2025-06-29 22:33:09+00
1096	178	3	54.52	EUR	0.65	completed	\N	2025-06-29 23:33:20+00
1097	543	18	133.84	USD	2.68	completed	\N	2025-06-30 00:11:01+00
1098	204	31	19.99	EUR	0.40	completed	\N	2025-06-30 04:49:57+00
1099	559	2	1864.56	TRY	22.37	completed	\N	2025-06-30 13:06:41+00
1100	319	37	187.92	EUR	1.50	completed	\N	2025-06-30 13:37:12+00
1101	445	7	35.52	USD	0.64	completed	\N	2025-06-30 16:20:31+00
1102	388	6	44.88	USD	0.81	completed	\N	2025-06-30 19:10:19+00
1103	32	56	22.66	GBP	0.34	completed	\N	2025-06-30 21:21:26+00
1104	219	10	39.92	USD	0.72	completed	\N	2025-06-30 22:00:21+00
1105	181	18	130.93	GBP	2.62	completed	\N	2025-06-30 23:09:40+00
1106	51	26	765.08	EUR	12.24	completed	\N	2025-07-01 11:08:50+00
1107	439	4	120.98	USD	1.45	completed	\N	2025-07-01 12:57:54+00
1108	163	1	3654.19	TRY	43.85	completed	\N	2025-07-01 16:02:45+00
1109	55	56	17.85	EUR	0.27	completed	\N	2025-07-01 16:41:40+00
1110	17	9	42.09	EUR	0.76	completed	\N	2025-07-02 01:18:55+00
1111	546	48	220.43	USD	2.65	completed	\N	2025-07-02 06:26:18+00
1112	114	6	122.70	EUR	2.21	completed	\N	2025-07-02 07:11:27+00
1113	576	52	1465.53	TRY	36.64	completed	\N	2025-07-02 07:53:00+00
1114	373	36	83.14	USD	0.67	completed	\N	2025-07-02 10:53:11+00
1115	381	2	1701.53	TRY	20.42	completed	\N	2025-07-02 12:19:55+00
1116	398	8	32.76	EUR	0.59	completed	\N	2025-07-02 13:10:14+00
1117	181	47	69.52	GBP	0.83	completed	\N	2025-07-02 20:33:51+00
1118	335	46	199.92	EUR	0.00	failed	insufficient_funds	2025-07-03 00:11:31+00
1119	220	24	47.48	USD	0.47	completed	\N	2025-07-03 02:33:33+00
1120	383	47	108.74	USD	1.30	completed	\N	2025-07-03 03:08:44+00
1121	266	6	50.08	EUR	0.90	completed	\N	2025-07-03 08:56:40+00
1122	400	6	42.30	USD	0.76	completed	\N	2025-07-03 09:39:55+00
1123	297	50	8920.14	TRY	107.04	completed	\N	2025-07-03 09:47:33+00
1124	320	24	147.13	USD	1.47	completed	\N	2025-07-03 13:24:56+00
1125	35	11	129.06	EUR	1.94	completed	\N	2025-07-03 14:32:49+00
1126	411	21	123.61	EUR	1.24	completed	\N	2025-07-03 16:22:23+00
1127	446	6	18.80	USD	0.34	completed	\N	2025-07-03 19:49:23+00
1128	349	3	739.50	TRY	8.87	completed	\N	2025-07-03 21:11:50+00
1129	16	28	101.86	USD	1.63	completed	\N	2025-07-04 01:54:34+00
1130	110	16	243.82	EUR	4.88	completed	\N	2025-07-04 07:03:50+00
1131	516	1	34.53	USD	0.41	completed	\N	2025-07-04 19:20:55+00
1132	459	31	4609.48	TRY	92.19	completed	\N	2025-07-04 19:48:43+00
1133	516	35	64.87	USD	1.30	completed	\N	2025-07-04 21:25:45+00
1134	285	18	41.19	GBP	0.82	completed	\N	2025-07-05 02:50:50+00
1135	163	60	1171.67	TRY	0.00	refunded	\N	2025-07-05 03:22:21+00
1136	331	58	15.83	USD	0.24	completed	\N	2025-07-05 03:33:10+00
1137	204	41	9.78	EUR	0.00	refunded	\N	2025-07-05 04:16:37+00
1138	557	27	610.08	USD	9.76	completed	\N	2025-07-05 13:49:25+00
1139	458	13	767.32	USD	11.51	completed	\N	2025-07-05 16:06:10+00
1140	454	26	475.50	GBP	7.61	completed	\N	2025-07-05 17:42:25+00
1141	445	1	63.66	USD	0.00	refunded	\N	2025-07-05 17:54:56+00
1142	258	2	43.13	USD	0.52	completed	\N	2025-07-05 18:27:39+00
1143	174	33	42.31	USD	0.85	completed	\N	2025-07-05 21:40:48+00
1144	514	55	1125.40	TRY	28.14	completed	\N	2025-07-05 22:08:45+00
1145	504	16	106.28	EUR	0.00	refunded	\N	2025-07-06 02:37:58+00
1146	320	54	225.92	USD	5.65	completed	\N	2025-07-06 07:33:56+00
1147	56	51	32.61	USD	0.82	completed	\N	2025-07-06 09:11:55+00
1148	175	37	57.94	USD	0.46	completed	\N	2025-07-06 10:01:53+00
1149	317	30	224.18	USD	3.59	completed	\N	2025-07-06 20:42:20+00
1150	163	27	11373.14	TRY	181.97	completed	\N	2025-07-06 20:53:54+00
1151	261	1	19.93	GBP	0.00	refunded	\N	2025-07-07 07:34:20+00
1152	373	37	85.71	USD	0.69	completed	\N	2025-07-07 07:42:30+00
1153	190	58	510.31	TRY	7.65	completed	\N	2025-07-07 20:41:36+00
1154	430	21	2391.73	TRY	23.92	completed	\N	2025-07-07 21:47:30+00
1155	567	10	1941.17	TRY	34.94	completed	\N	2025-07-07 23:24:29+00
1156	350	24	31.40	USD	0.31	completed	\N	2025-07-08 00:17:06+00
1157	400	1	41.67	USD	0.50	completed	\N	2025-07-08 00:20:09+00
1158	421	7	81.92	USD	1.47	completed	\N	2025-07-08 05:53:11+00
1159	330	8	40.03	GBP	0.72	completed	\N	2025-07-08 16:05:29+00
1160	559	42	1020.81	TRY	22.46	completed	\N	2025-07-08 20:57:23+00
1161	18	5	3410.80	TRY	40.93	completed	\N	2025-07-08 23:11:18+00
1162	187	21	58.66	USD	0.59	completed	\N	2025-07-09 05:11:27+00
1163	49	15	423.09	USD	6.35	completed	\N	2025-07-09 13:10:19+00
1164	547	56	16.62	USD	0.25	completed	\N	2025-07-09 14:35:25+00
1165	48	3	23.58	EUR	0.28	completed	\N	2025-07-09 17:43:35+00
1166	193	45	528.67	TRY	11.63	completed	\N	2025-07-09 17:47:49+00
1167	379	51	154.53	USD	3.86	completed	\N	2025-07-09 20:19:41+00
1168	557	43	8.09	USD	0.18	completed	\N	2025-07-09 20:30:33+00
1169	152	3	45.09	GBP	0.54	completed	\N	2025-07-09 22:13:59+00
1170	69	47	1196.68	TRY	14.36	completed	\N	2025-07-09 23:50:39+00
1171	328	19	1172.45	EUR	23.45	completed	\N	2025-07-10 00:30:09+00
1172	341	7	84.06	USD	1.51	completed	\N	2025-07-10 03:12:31+00
1173	541	24	2901.55	TRY	29.02	completed	\N	2025-07-10 04:08:04+00
1174	273	8	615.95	TRY	11.09	completed	\N	2025-07-10 04:40:23+00
1175	308	51	80.99	USD	2.02	completed	\N	2025-07-10 07:12:05+00
1176	193	2	524.40	TRY	6.29	completed	\N	2025-07-10 08:07:27+00
1177	179	5	2108.53	TRY	25.30	completed	\N	2025-07-10 10:17:11+00
1178	86	6	30.52	GBP	0.55	completed	\N	2025-07-10 11:19:26+00
1179	565	31	1451.72	TRY	29.03	completed	\N	2025-07-10 13:37:21+00
1180	186	58	917.88	TRY	13.77	completed	\N	2025-07-10 16:37:37+00
1181	135	5	92.22	USD	1.11	completed	\N	2025-07-10 22:24:41+00
1182	316	21	77.95	EUR	0.78	completed	\N	2025-07-11 00:27:19+00
1183	44	4	3418.50	TRY	0.00	failed	insufficient_funds	2025-07-11 00:50:41+00
1184	510	1	104.42	USD	1.25	completed	\N	2025-07-11 00:53:28+00
1185	18	6	6465.26	TRY	116.37	completed	\N	2025-07-11 02:19:48+00
1186	341	20	2156.28	USD	43.13	completed	\N	2025-07-11 05:46:34+00
1187	80	6	33.23	USD	0.60	completed	\N	2025-07-11 06:06:22+00
1188	410	6	24.83	GBP	0.45	completed	\N	2025-07-11 13:38:26+00
1189	144	57	11.15	USD	0.17	completed	\N	2025-07-11 13:40:34+00
1190	461	1	27.53	USD	0.33	completed	\N	2025-07-11 18:00:11+00
1191	320	12	1102.81	USD	0.00	failed	insufficient_funds	2025-07-11 19:18:27+00
1192	341	7	130.23	USD	2.34	completed	\N	2025-07-12 00:50:32+00
1193	320	21	112.44	USD	1.12	completed	\N	2025-07-12 04:10:29+00
1194	545	56	25.54	USD	0.38	completed	\N	2025-07-12 07:39:18+00
1195	219	1	26.03	USD	0.31	completed	\N	2025-07-12 10:10:44+00
1196	447	37	1941.24	TRY	15.53	completed	\N	2025-07-12 13:50:47+00
1197	412	33	110.88	GBP	2.22	completed	\N	2025-07-12 16:10:24+00
1198	454	36	109.49	GBP	0.88	completed	\N	2025-07-12 16:57:16+00
1199	138	26	35398.73	TRY	566.38	completed	\N	2025-07-12 20:02:02+00
1200	135	43	10.06	USD	0.22	completed	\N	2025-07-13 04:08:15+00
1201	536	33	281.46	USD	5.63	completed	\N	2025-07-13 15:19:20+00
1202	273	2	1283.14	TRY	15.40	completed	\N	2025-07-13 17:21:05+00
1203	397	26	404.98	USD	6.48	completed	\N	2025-07-13 17:38:39+00
1204	365	31	98.65	EUR	1.97	completed	\N	2025-07-14 05:12:45+00
1205	524	41	15.07	EUR	0.33	completed	\N	2025-07-14 14:20:15+00
1206	559	26	17130.24	TRY	274.08	completed	\N	2025-07-14 16:03:09+00
1207	233	7	1492.86	TRY	26.87	completed	\N	2025-07-14 16:42:17+00
1208	459	2	990.22	TRY	11.88	completed	\N	2025-07-14 16:44:00+00
1209	117	1	96.51	EUR	1.16	completed	\N	2025-07-14 19:31:21+00
1210	44	22	2678.11	TRY	26.78	completed	\N	2025-07-14 19:57:11+00
1211	536	8	27.88	USD	0.50	completed	\N	2025-07-14 23:33:28+00
1212	280	4	36.55	EUR	0.44	completed	\N	2025-07-15 00:09:03+00
1213	319	41	28.19	EUR	0.62	completed	\N	2025-07-15 00:44:12+00
1214	181	54	47.39	GBP	1.18	completed	\N	2025-07-15 02:14:33+00
1215	44	41	1013.38	TRY	22.29	completed	\N	2025-07-15 02:35:57+00
1216	235	47	74.35	USD	0.89	completed	\N	2025-07-15 04:28:46+00
1217	440	44	18.04	EUR	0.40	completed	\N	2025-07-15 08:31:02+00
1218	355	37	7001.44	TRY	56.01	completed	\N	2025-07-15 08:48:53+00
1219	330	4	26.15	GBP	0.31	completed	\N	2025-07-15 14:20:43+00
1220	543	32	135.42	USD	0.00	refunded	\N	2025-07-15 16:48:10+00
1221	285	3	21.97	GBP	0.26	completed	\N	2025-07-15 19:31:51+00
1222	398	26	657.52	EUR	0.00	failed	insufficient_funds	2025-07-15 22:18:57+00
1223	73	27	46021.73	TRY	736.35	completed	\N	2025-07-16 00:08:54+00
1224	121	4	27.05	EUR	0.32	completed	\N	2025-07-16 04:44:49+00
1225	108	35	63.78	EUR	1.28	completed	\N	2025-07-16 12:04:30+00
1226	153	31	100.63	GBP	2.01	completed	\N	2025-07-16 12:37:37+00
1227	383	3	69.80	USD	0.84	completed	\N	2025-07-16 16:40:29+00
1228	195	35	105.56	EUR	2.11	completed	\N	2025-07-16 17:09:20+00
1229	65	36	110.11	USD	0.88	completed	\N	2025-07-16 18:02:32+00
1230	198	31	142.07	EUR	2.84	completed	\N	2025-07-16 20:16:38+00
1231	327	57	457.44	TRY	6.86	completed	\N	2025-07-17 00:15:01+00
1232	39	36	145.37	USD	1.16	completed	\N	2025-07-17 01:20:14+00
1233	398	5	24.52	EUR	0.29	completed	\N	2025-07-17 06:52:55+00
1234	544	1	40.73	EUR	0.49	completed	\N	2025-07-17 09:31:06+00
1235	282	38	63.62	USD	0.51	completed	\N	2025-07-17 10:05:11+00
1236	440	13	279.65	EUR	4.19	completed	\N	2025-07-17 16:42:36+00
1237	372	11	76713.83	TRY	1150.71	completed	\N	2025-07-17 19:39:13+00
1238	586	60	14.74	USD	0.22	completed	\N	2025-07-17 21:49:21+00
1239	506	7	39.46	USD	0.71	completed	\N	2025-07-18 02:30:58+00
1240	76	7	679.53	TRY	12.23	completed	\N	2025-07-18 03:43:45+00
1241	364	11	614.76	EUR	9.22	completed	\N	2025-07-18 11:36:02+00
1242	219	8	46.65	USD	0.84	completed	\N	2025-07-18 13:47:26+00
1243	29	1	77.28	EUR	0.93	completed	\N	2025-07-18 14:26:19+00
1244	108	21	33.94	EUR	0.34	completed	\N	2025-07-18 15:31:54+00
1245	412	22	124.69	GBP	1.25	completed	\N	2025-07-18 22:36:38+00
1246	135	1	56.75	USD	0.68	completed	\N	2025-07-18 23:07:50+00
1247	255	21	58.85	USD	0.59	completed	\N	2025-07-19 01:23:23+00
1248	474	21	55.68	USD	0.56	completed	\N	2025-07-19 02:20:59+00
1249	174	8	51.11	USD	0.00	refunded	\N	2025-07-19 02:46:15+00
1250	199	26	23.18	GBP	0.37	completed	\N	2025-07-19 02:53:45+00
1251	143	31	45.36	GBP	0.91	completed	\N	2025-07-19 11:42:11+00
1252	249	51	131.95	USD	3.30	completed	\N	2025-07-19 14:10:11+00
1253	241	6	1428.30	TRY	25.71	completed	\N	2025-07-19 15:35:11+00
1254	420	34	201.21	EUR	4.02	completed	\N	2025-07-19 18:33:09+00
1255	220	28	158.66	USD	2.54	completed	\N	2025-07-19 18:40:25+00
1256	404	47	3335.11	TRY	40.02	completed	\N	2025-07-20 10:57:22+00
1257	543	31	82.04	USD	1.64	completed	\N	2025-07-20 11:53:53+00
1258	388	24	101.46	USD	1.01	completed	\N	2025-07-20 13:15:48+00
1259	175	9	19.97	USD	0.36	completed	\N	2025-07-20 13:41:28+00
1260	451	31	106.47	USD	2.13	completed	\N	2025-07-20 18:57:19+00
1261	371	3	23.53	EUR	0.28	completed	\N	2025-07-20 19:24:09+00
1262	310	2	102.82	EUR	1.23	completed	\N	2025-07-20 20:50:50+00
1263	33	36	50.66	EUR	0.41	completed	\N	2025-07-20 23:15:33+00
1264	393	6	20.06	EUR	0.36	completed	\N	2025-07-21 02:11:23+00
1265	239	21	56.02	EUR	0.56	completed	\N	2025-07-21 06:54:52+00
1266	27	37	63.11	EUR	0.50	completed	\N	2025-07-21 08:18:29+00
1267	69	4	758.37	TRY	9.10	completed	\N	2025-07-21 23:24:54+00
1268	200	46	308.87	USD	3.71	completed	\N	2025-07-22 00:47:53+00
1269	286	22	25.47	USD	0.25	completed	\N	2025-07-22 07:35:40+00
1270	49	42	25.93	USD	0.57	completed	\N	2025-07-22 11:42:03+00
1271	320	51	126.79	USD	3.17	completed	\N	2025-07-22 12:04:48+00
1272	412	22	77.82	GBP	0.78	completed	\N	2025-07-22 14:53:36+00
1273	279	1	32.29	USD	0.39	completed	\N	2025-07-23 00:12:41+00
1274	324	2	25.65	USD	0.31	completed	\N	2025-07-23 00:20:39+00
1275	57	2	80.31	GBP	0.96	completed	\N	2025-07-23 01:02:52+00
1276	381	46	3392.71	TRY	40.71	completed	\N	2025-07-23 05:05:28+00
1277	463	23	38.33	GBP	0.38	completed	\N	2025-07-23 13:37:27+00
1278	273	26	1391.66	TRY	22.27	completed	\N	2025-07-23 16:34:02+00
1279	120	47	132.78	EUR	1.59	completed	\N	2025-07-23 18:21:56+00
1280	511	1	34.43	EUR	0.41	completed	\N	2025-07-24 00:37:38+00
1281	80	13	527.40	USD	7.91	completed	\N	2025-07-24 03:00:22+00
1282	559	31	6533.47	TRY	130.67	completed	\N	2025-07-24 09:56:47+00
1283	116	2	41.07	USD	0.49	completed	\N	2025-07-24 13:15:19+00
1284	186	31	5180.20	TRY	103.60	completed	\N	2025-07-24 17:17:32+00
1285	412	6	46.11	GBP	0.83	completed	\N	2025-07-24 17:19:51+00
1286	448	34	3631.10	TRY	72.62	completed	\N	2025-07-24 20:56:48+00
1287	175	32	35.07	USD	0.70	completed	\N	2025-07-25 13:50:13+00
1288	279	33	37.79	USD	0.76	completed	\N	2025-07-25 14:15:06+00
1289	320	51	134.04	USD	3.35	completed	\N	2025-07-25 20:55:19+00
1290	248	36	136.69	USD	1.09	completed	\N	2025-07-26 01:31:09+00
1291	82	26	449.99	EUR	7.20	completed	\N	2025-07-26 05:16:58+00
1292	167	16	395.77	USD	7.92	completed	\N	2025-07-26 06:26:43+00
1293	439	29	674.99	USD	10.80	completed	\N	2025-07-26 11:15:29+00
1294	76	28	7935.82	TRY	126.97	completed	\N	2025-07-26 13:01:32+00
1295	323	46	41.64	EUR	0.00	refunded	\N	2025-07-26 17:23:07+00
1296	407	28	36.50	USD	0.58	completed	\N	2025-07-26 17:34:49+00
1297	144	21	44.64	USD	0.45	completed	\N	2025-07-26 17:38:30+00
1298	44	59	329.15	TRY	4.94	completed	\N	2025-07-26 17:53:56+00
1299	187	23	55.28	USD	0.55	completed	\N	2025-07-26 22:43:59+00
1300	89	21	1396.04	TRY	13.96	completed	\N	2025-07-27 02:46:26+00
1301	9	34	29.03	EUR	0.58	completed	\N	2025-07-27 03:13:10+00
1302	163	7	890.22	TRY	16.02	completed	\N	2025-07-27 09:01:46+00
1303	545	56	13.82	USD	0.21	completed	\N	2025-07-27 16:31:30+00
1304	355	12	29058.41	TRY	435.88	completed	\N	2025-07-27 18:02:33+00
1305	210	26	811.18	USD	12.98	completed	\N	2025-07-27 20:03:50+00
1306	117	57	12.01	EUR	0.18	completed	\N	2025-07-27 20:48:20+00
1307	116	43	25.38	USD	0.56	completed	\N	2025-07-27 23:56:13+00
1308	59	48	8293.74	TRY	99.52	completed	\N	2025-07-28 01:29:39+00
1309	470	39	55.62	USD	0.44	completed	\N	2025-07-28 03:41:26+00
1310	96	22	50.70	USD	0.51	completed	\N	2025-07-28 04:02:33+00
1311	355	57	3677.39	TRY	55.16	completed	\N	2025-07-28 05:32:47+00
1312	237	9	16.17	EUR	0.00	refunded	\N	2025-07-28 12:02:45+00
1313	576	51	3153.31	TRY	78.83	completed	\N	2025-07-28 18:42:11+00
1314	537	42	9.09	EUR	0.20	completed	\N	2025-07-29 11:09:05+00
1315	503	45	17.21	USD	0.38	completed	\N	2025-07-29 22:44:59+00
1316	166	29	13961.13	TRY	223.38	completed	\N	2025-07-29 23:10:59+00
1317	567	56	1090.48	TRY	16.36	completed	\N	2025-07-29 23:15:57+00
1318	195	47	105.99	EUR	1.27	completed	\N	2025-07-30 04:07:47+00
1319	204	26	73.14	EUR	1.17	completed	\N	2025-07-30 07:52:46+00
1320	576	3	1066.20	TRY	12.79	completed	\N	2025-07-30 09:00:30+00
1321	355	53	14533.22	TRY	0.00	failed	card_declined	2025-07-30 10:36:41+00
1322	218	13	471.49	USD	7.07	completed	\N	2025-07-30 11:17:30+00
1323	190	23	2657.63	TRY	26.58	completed	\N	2025-07-30 18:36:58+00
1324	73	27	30826.74	TRY	493.23	completed	\N	2025-07-30 22:15:41+00
1325	468	28	752.31	USD	12.04	completed	\N	2025-07-31 10:27:42+00
1326	388	26	1949.21	USD	0.00	failed	insufficient_funds	2025-07-31 21:34:25+00
1327	190	1	1542.15	TRY	18.51	completed	\N	2025-07-31 23:48:48+00
1328	417	8	65.29	GBP	1.18	completed	\N	2025-08-01 00:04:54+00
1329	51	27	4124.86	EUR	66.00	completed	\N	2025-08-01 09:07:15+00
1330	254	16	5970.68	TRY	119.41	completed	\N	2025-08-01 11:42:33+00
1331	516	14	247.08	USD	3.71	completed	\N	2025-08-01 12:14:33+00
1332	564	49	209.22	EUR	2.51	completed	\N	2025-08-02 00:22:23+00
1333	150	21	1549.62	TRY	15.50	completed	\N	2025-08-02 03:08:58+00
1334	308	44	10.99	USD	0.00	failed	card_declined	2025-08-02 03:23:23+00
1335	27	31	148.05	EUR	2.96	completed	\N	2025-08-02 06:27:13+00
1336	581	27	635.13	USD	10.16	completed	\N	2025-08-02 09:17:11+00
1337	477	9	55.85	USD	1.01	completed	\N	2025-08-02 11:28:25+00
1338	279	27	560.39	USD	8.97	completed	\N	2025-08-02 11:52:04+00
1339	188	33	108.89	EUR	2.18	completed	\N	2025-08-02 15:41:15+00
1340	398	1	129.99	EUR	1.56	completed	\N	2025-08-02 19:38:12+00
1341	355	6	1373.73	TRY	24.73	completed	\N	2025-08-03 00:34:31+00
1342	105	57	33.50	EUR	0.50	completed	\N	2025-08-03 01:26:19+00
1343	311	32	113.41	USD	2.27	completed	\N	2025-08-03 02:44:08+00
1344	145	47	300.38	EUR	3.60	completed	\N	2025-08-03 02:56:05+00
1345	384	57	15.94	GBP	0.24	completed	\N	2025-08-03 08:17:24+00
1346	318	3	59.48	GBP	0.71	completed	\N	2025-08-03 10:18:11+00
1347	564	21	52.00	EUR	0.52	completed	\N	2025-08-03 15:33:34+00
1348	239	9	57.41	EUR	1.03	completed	\N	2025-08-03 16:07:30+00
1349	402	51	2053.07	TRY	51.33	completed	\N	2025-08-03 16:07:58+00
1350	282	20	558.74	USD	11.17	completed	\N	2025-08-04 02:34:15+00
1351	312	1	3733.64	TRY	44.80	completed	\N	2025-08-04 05:47:01+00
1352	348	15	365.68	USD	5.49	completed	\N	2025-08-04 11:29:12+00
1353	454	33	35.00	GBP	0.70	completed	\N	2025-08-04 13:19:03+00
1354	420	52	12.88	EUR	0.32	completed	\N	2025-08-04 17:22:52+00
1355	319	52	43.14	EUR	1.08	completed	\N	2025-08-04 17:39:14+00
1356	576	52	3169.29	TRY	79.23	completed	\N	2025-08-04 19:45:42+00
1357	153	3	14.99	GBP	0.18	completed	\N	2025-08-04 20:20:49+00
1358	449	1	3089.95	TRY	37.08	completed	\N	2025-08-04 21:07:27+00
1359	406	6	17.63	GBP	0.32	completed	\N	2025-08-05 02:36:48+00
1360	564	37	97.68	EUR	0.78	completed	\N	2025-08-05 06:39:57+00
1361	506	46	225.21	USD	2.70	completed	\N	2025-08-05 08:04:41+00
1362	399	28	844.46	EUR	13.51	completed	\N	2025-08-05 21:32:34+00
1363	317	42	20.76	USD	0.46	completed	\N	2025-08-06 13:29:55+00
1364	8	24	3272.02	TRY	32.72	completed	\N	2025-08-06 16:08:52+00
1365	438	26	703.90	EUR	11.26	completed	\N	2025-08-06 21:09:21+00
1366	261	5	22.61	GBP	0.27	completed	\N	2025-08-06 22:07:16+00
1367	53	6	94.22	USD	1.70	completed	\N	2025-08-07 01:50:25+00
1368	147	22	129.28	USD	1.29	completed	\N	2025-08-07 04:39:21+00
1369	10	34	7766.27	TRY	155.33	completed	\N	2025-08-07 04:48:53+00
1370	140	58	11.67	EUR	0.18	completed	\N	2025-08-07 05:39:34+00
1371	140	37	100.75	EUR	0.81	completed	\N	2025-08-07 08:27:29+00
1372	96	44	13.20	USD	0.29	completed	\N	2025-08-07 08:43:59+00
1373	107	26	97.36	USD	1.56	completed	\N	2025-08-07 12:52:46+00
1374	59	6	1363.76	TRY	24.55	completed	\N	2025-08-07 17:56:49+00
1375	73	51	4097.09	TRY	102.43	completed	\N	2025-08-07 19:58:24+00
1376	398	4	44.29	EUR	0.53	completed	\N	2025-08-08 03:24:11+00
1377	2	31	120.75	EUR	2.42	completed	\N	2025-08-08 04:23:52+00
1378	298	6	42.62	USD	0.77	completed	\N	2025-08-08 04:39:37+00
1379	504	1	24.73	EUR	0.30	completed	\N	2025-08-08 05:04:25+00
1380	335	3	48.51	EUR	0.58	completed	\N	2025-08-08 06:27:40+00
1381	278	6	34.49	USD	0.62	completed	\N	2025-08-08 08:48:01+00
1382	503	2	118.21	USD	1.42	completed	\N	2025-08-08 09:12:34+00
1383	315	59	19.56	GBP	0.29	completed	\N	2025-08-08 11:25:02+00
1384	414	50	180.75	EUR	2.17	completed	\N	2025-08-08 11:30:06+00
1385	320	13	3407.11	USD	51.11	completed	\N	2025-08-08 13:15:09+00
1386	379	17	1191.08	USD	0.00	failed	fraud_suspected	2025-08-08 13:35:58+00
1387	116	51	32.39	USD	0.81	completed	\N	2025-08-08 15:31:30+00
1388	289	1	30.71	GBP	0.37	completed	\N	2025-08-08 17:20:22+00
1389	503	32	100.41	USD	0.00	failed	insufficient_funds	2025-08-09 02:30:36+00
1390	318	1	50.87	GBP	0.61	completed	\N	2025-08-09 02:50:16+00
1391	232	11	490.18	USD	7.35	completed	\N	2025-08-09 06:25:40+00
1392	187	2	41.49	USD	0.50	completed	\N	2025-08-09 07:27:42+00
1393	561	59	11.58	EUR	0.17	completed	\N	2025-08-09 12:54:26+00
1394	202	26	611.71	EUR	0.00	failed	insufficient_funds	2025-08-10 00:21:54+00
1395	503	22	43.51	USD	0.44	completed	\N	2025-08-10 04:13:25+00
1396	451	4	19.35	USD	0.23	completed	\N	2025-08-10 09:03:32+00
1397	396	56	20.01	GBP	0.30	completed	\N	2025-08-10 11:15:34+00
1398	26	6	45.40	USD	0.82	completed	\N	2025-08-10 13:54:39+00
1399	546	21	46.28	USD	0.46	completed	\N	2025-08-10 17:58:37+00
1400	111	46	40.40	USD	0.48	completed	\N	2025-08-10 19:33:22+00
1401	279	42	17.38	USD	0.00	refunded	\N	2025-08-10 21:38:18+00
1402	186	31	3352.26	TRY	67.05	completed	\N	2025-08-11 02:18:00+00
1403	302	23	38.38	EUR	0.38	completed	\N	2025-08-11 04:07:53+00
1404	374	51	2401.91	TRY	60.05	completed	\N	2025-08-11 16:00:24+00
1405	514	58	701.63	TRY	10.52	completed	\N	2025-08-11 17:55:01+00
1406	454	31	90.72	GBP	1.81	completed	\N	2025-08-12 00:21:53+00
1407	442	50	101.98	USD	1.22	completed	\N	2025-08-12 04:41:39+00
1408	59	1	1685.91	TRY	0.00	failed	card_declined	2025-08-12 07:06:47+00
1409	320	21	79.73	USD	0.80	completed	\N	2025-08-12 08:36:45+00
1410	356	1	41.14	GBP	0.49	completed	\N	2025-08-12 08:52:41+00
1411	478	56	8.65	EUR	0.13	completed	\N	2025-08-12 12:52:16+00
1412	228	42	357.00	TRY	7.85	completed	\N	2025-08-12 13:16:12+00
1413	410	36	63.19	GBP	0.00	failed	insufficient_funds	2025-08-12 21:42:29+00
1414	65	51	69.18	USD	1.73	completed	\N	2025-08-12 23:27:49+00
1415	89	7	1783.63	TRY	32.11	completed	\N	2025-08-13 00:51:45+00
1416	518	32	46.56	USD	0.93	completed	\N	2025-08-13 07:01:39+00
1417	194	39	195.23	USD	1.56	completed	\N	2025-08-13 13:31:38+00
1418	62	41	34.98	USD	0.77	completed	\N	2025-08-13 20:08:19+00
1419	128	8	1179.40	TRY	21.23	completed	\N	2025-08-13 20:38:15+00
1420	547	1	13.04	USD	0.16	completed	\N	2025-08-14 11:05:34+00
1421	373	37	89.50	USD	0.72	completed	\N	2025-08-14 14:31:41+00
1422	242	3	163.54	USD	1.96	completed	\N	2025-08-14 17:48:58+00
1423	257	56	701.18	TRY	10.52	completed	\N	2025-08-14 22:49:44+00
1424	195	36	67.65	EUR	0.54	completed	\N	2025-08-15 01:35:11+00
1425	412	32	99.97	GBP	2.00	completed	\N	2025-08-15 02:32:33+00
1426	96	51	29.65	USD	0.74	completed	\N	2025-08-15 07:18:00+00
1427	546	9	55.02	USD	0.00	refunded	\N	2025-08-15 11:11:11+00
1428	1	3	1069.46	TRY	12.83	completed	\N	2025-08-15 17:46:27+00
1429	329	7	19.83	EUR	0.36	completed	\N	2025-08-15 21:01:43+00
1430	228	54	4475.43	TRY	111.89	completed	\N	2025-08-15 21:23:19+00
1431	424	8	26.20	EUR	0.47	completed	\N	2025-08-16 00:37:12+00
1432	478	41	9.58	EUR	0.21	completed	\N	2025-08-16 02:08:22+00
1433	403	57	16.21	USD	0.24	completed	\N	2025-08-16 06:39:44+00
1434	418	35	21.96	USD	0.44	completed	\N	2025-08-16 07:01:36+00
1435	261	5	22.89	GBP	0.27	completed	\N	2025-08-16 07:02:50+00
1436	444	23	2556.70	TRY	25.57	completed	\N	2025-08-16 10:23:54+00
1437	8	52	7006.60	TRY	175.17	completed	\N	2025-08-16 11:50:33+00
1438	216	45	6.46	GBP	0.14	completed	\N	2025-08-16 13:54:33+00
1439	285	6	50.51	GBP	0.91	completed	\N	2025-08-16 15:57:34+00
1440	430	1	1963.38	TRY	23.56	completed	\N	2025-08-16 19:49:03+00
1441	181	35	80.75	GBP	1.62	completed	\N	2025-08-16 20:00:28+00
1442	502	9	899.06	TRY	16.18	completed	\N	2025-08-16 22:55:32+00
1443	397	21	26.98	USD	0.27	completed	\N	2025-08-17 03:16:43+00
1444	188	6	180.81	EUR	3.25	completed	\N	2025-08-17 12:30:25+00
1445	494	21	53.45	USD	0.53	completed	\N	2025-08-18 00:14:57+00
1446	120	24	28.40	EUR	0.28	completed	\N	2025-08-18 01:52:55+00
1447	198	24	107.10	EUR	1.07	completed	\N	2025-08-18 04:14:04+00
1448	185	6	2346.76	TRY	42.24	completed	\N	2025-08-18 10:07:12+00
1449	581	28	90.18	USD	1.44	completed	\N	2025-08-18 11:23:26+00
1450	222	7	558.86	TRY	10.06	completed	\N	2025-08-18 13:01:25+00
1451	282	57	19.17	USD	0.29	completed	\N	2025-08-18 13:55:30+00
1452	494	18	399.19	USD	7.98	completed	\N	2025-08-18 15:34:21+00
1453	117	58	18.38	EUR	0.28	completed	\N	2025-08-18 18:37:16+00
1454	131	31	124.74	EUR	2.49	completed	\N	2025-08-18 19:39:43+00
1455	366	2	33.22	USD	0.40	completed	\N	2025-08-19 04:57:02+00
1456	320	36	469.77	USD	3.76	completed	\N	2025-08-19 05:48:43+00
1457	373	41	14.28	USD	0.31	completed	\N	2025-08-19 08:28:21+00
1458	504	36	64.75	EUR	0.52	completed	\N	2025-08-19 12:49:37+00
1459	8	37	5561.54	TRY	44.49	completed	\N	2025-08-19 15:17:38+00
1460	320	29	667.12	USD	0.00	failed	insufficient_funds	2025-08-19 19:56:07+00
1461	16	56	13.04	USD	0.20	completed	\N	2025-08-19 23:08:22+00
1462	321	51	318.39	EUR	7.96	completed	\N	2025-08-19 23:14:11+00
1463	412	18	677.58	GBP	13.55	completed	\N	2025-08-19 23:42:37+00
1464	514	2	2400.20	TRY	28.80	completed	\N	2025-08-20 00:36:23+00
1465	186	38	2020.07	TRY	16.16	completed	\N	2025-08-20 00:48:59+00
1466	349	16	15138.78	TRY	302.78	completed	\N	2025-08-20 02:08:04+00
1467	428	7	37.79	USD	0.68	completed	\N	2025-08-20 06:18:44+00
1468	418	2	21.07	USD	0.25	completed	\N	2025-08-20 06:56:36+00
1469	323	18	400.82	EUR	8.02	completed	\N	2025-08-20 06:59:24+00
1470	319	7	77.61	EUR	1.40	completed	\N	2025-08-20 14:49:08+00
1471	57	1	61.92	GBP	0.74	completed	\N	2025-08-20 18:12:33+00
1472	117	21	60.39	EUR	0.60	completed	\N	2025-08-21 02:20:12+00
1473	278	56	13.02	USD	0.20	completed	\N	2025-08-21 03:51:23+00
1474	366	16	435.93	USD	8.72	completed	\N	2025-08-21 07:50:02+00
1475	450	6	833.47	TRY	15.00	completed	\N	2025-08-21 10:35:30+00
1476	457	21	62.38	GBP	0.62	completed	\N	2025-08-21 15:59:05+00
1477	349	17	5995.28	TRY	119.91	completed	\N	2025-08-21 16:48:34+00
1478	149	57	23.06	USD	0.35	completed	\N	2025-08-21 20:58:44+00
1479	59	2	1225.48	TRY	14.71	completed	\N	2025-08-22 06:17:12+00
1480	147	37	46.38	USD	0.37	completed	\N	2025-08-22 10:50:04+00
1481	9	56	7.65	EUR	0.11	completed	\N	2025-08-22 13:47:39+00
1482	164	51	5184.21	TRY	129.61	completed	\N	2025-08-22 14:46:57+00
1483	516	34	74.69	USD	1.49	completed	\N	2025-08-22 14:53:19+00
1484	10	21	2864.35	TRY	28.64	completed	\N	2025-08-22 17:31:02+00
1485	424	58	8.08	EUR	0.12	completed	\N	2025-08-22 21:16:22+00
1486	418	7	22.98	USD	0.41	completed	\N	2025-08-22 22:46:54+00
1487	146	41	26.02	EUR	0.57	completed	\N	2025-08-22 23:17:49+00
1488	138	48	8058.73	TRY	96.70	completed	\N	2025-08-22 23:40:28+00
1489	554	21	2531.88	TRY	25.32	completed	\N	2025-08-23 02:07:35+00
1490	350	57	14.90	USD	0.22	completed	\N	2025-08-23 06:49:31+00
1491	471	32	105.97	EUR	2.12	completed	\N	2025-08-23 09:51:23+00
1492	576	53	2267.50	TRY	56.69	completed	\N	2025-08-23 17:56:26+00
1493	99	35	6051.21	TRY	121.02	completed	\N	2025-08-23 19:57:16+00
1494	101	6	51.99	EUR	0.94	completed	\N	2025-08-23 22:48:45+00
1495	506	1	49.01	USD	0.59	completed	\N	2025-08-24 00:25:35+00
1496	313	6	37.71	EUR	0.68	completed	\N	2025-08-24 04:01:32+00
1497	138	16	2797.93	TRY	55.96	completed	\N	2025-08-24 09:11:39+00
1498	76	11	46248.72	TRY	693.73	completed	\N	2025-08-24 17:20:38+00
1499	444	36	4522.64	TRY	36.18	completed	\N	2025-08-24 23:34:41+00
1500	439	18	243.66	USD	4.87	completed	\N	2025-08-25 02:02:06+00
1501	105	59	41.44	EUR	0.62	completed	\N	2025-08-25 09:16:24+00
1502	358	17	1198.23	USD	23.96	completed	\N	2025-08-25 13:08:47+00
1503	76	13	4470.27	TRY	67.05	completed	\N	2025-08-25 15:26:56+00
1504	463	51	171.20	GBP	4.28	completed	\N	2025-08-25 18:47:58+00
1505	569	23	41.00	EUR	0.41	completed	\N	2025-08-25 19:14:29+00
1506	498	7	68.86	USD	0.00	failed	card_declined	2025-08-25 21:45:18+00
1507	409	1	56.92	EUR	0.68	completed	\N	2025-08-26 01:22:08+00
1508	298	31	63.62	USD	0.00	refunded	\N	2025-08-26 04:42:20+00
1509	8	9	840.81	TRY	15.13	completed	\N	2025-08-26 09:38:37+00
1510	186	36	5001.76	TRY	40.01	completed	\N	2025-08-26 13:34:55+00
1511	550	36	234.63	EUR	1.88	completed	\N	2025-08-26 15:15:43+00
1512	302	12	389.06	EUR	5.84	completed	\N	2025-08-26 17:21:44+00
1513	137	5	32.72	EUR	0.39	completed	\N	2025-08-26 20:31:36+00
1514	10	2	1349.34	TRY	16.19	completed	\N	2025-08-26 20:34:54+00
1515	174	41	15.12	USD	0.33	completed	\N	2025-08-27 01:02:12+00
1516	31	38	116.45	USD	0.93	completed	\N	2025-08-27 03:08:08+00
1517	218	7	54.25	USD	0.98	completed	\N	2025-08-27 03:10:44+00
1518	498	10	13.27	USD	0.24	completed	\N	2025-08-27 09:38:25+00
1519	397	3	107.00	USD	1.28	completed	\N	2025-08-27 10:14:06+00
1520	355	12	137229.11	TRY	2058.44	completed	\N	2025-08-27 12:53:10+00
1521	403	8	32.03	USD	0.58	completed	\N	2025-08-27 14:27:28+00
1522	72	21	83.14	EUR	0.83	completed	\N	2025-08-27 17:13:42+00
1523	382	32	144.72	GBP	2.89	completed	\N	2025-08-28 03:45:09+00
1524	18	2	1234.42	TRY	14.81	completed	\N	2025-08-28 09:51:56+00
1525	235	38	108.12	USD	0.86	completed	\N	2025-08-28 11:35:59+00
1526	156	21	2375.45	TRY	23.75	completed	\N	2025-08-28 11:55:59+00
1527	361	53	66.51	GBP	1.66	completed	\N	2025-08-28 11:56:15+00
1528	444	43	724.14	TRY	15.93	completed	\N	2025-08-28 14:28:16+00
1529	508	56	361.39	TRY	5.42	completed	\N	2025-08-28 17:17:22+00
1530	207	17	32912.43	TRY	658.25	completed	\N	2025-08-28 17:34:40+00
1531	114	36	96.46	EUR	0.77	completed	\N	2025-08-28 21:33:00+00
1532	521	1	58.13	USD	0.70	completed	\N	2025-08-29 05:12:53+00
1533	284	2	82.48	USD	0.99	completed	\N	2025-08-29 05:34:12+00
1534	372	32	3600.60	TRY	72.01	completed	\N	2025-08-29 06:19:29+00
1535	460	58	2295.72	TRY	34.44	completed	\N	2025-08-29 08:08:46+00
1536	391	1	2867.80	TRY	34.41	completed	\N	2025-08-29 10:06:51+00
1537	576	24	2662.51	TRY	26.63	completed	\N	2025-08-29 11:05:32+00
1538	76	45	600.49	TRY	13.21	completed	\N	2025-08-29 12:50:03+00
1539	430	6	1291.67	TRY	23.25	completed	\N	2025-08-29 16:16:40+00
1540	59	6	1226.52	TRY	22.08	completed	\N	2025-08-29 17:09:16+00
1541	76	46	1795.53	TRY	21.55	completed	\N	2025-08-29 17:22:04+00
1542	567	5	2309.69	TRY	27.72	completed	\N	2025-08-29 22:10:08+00
1543	543	21	57.78	USD	0.58	completed	\N	2025-08-30 02:21:14+00
1544	83	58	21.47	EUR	0.32	completed	\N	2025-08-30 16:11:21+00
1545	308	49	172.04	USD	2.06	completed	\N	2025-08-30 18:00:36+00
1546	366	21	64.79	USD	0.65	completed	\N	2025-08-30 21:17:35+00
1547	187	1	47.64	USD	0.57	completed	\N	2025-08-30 23:46:36+00
1548	543	1	46.44	USD	0.56	completed	\N	2025-08-31 04:38:13+00
1549	505	57	742.65	TRY	11.14	completed	\N	2025-08-31 10:00:30+00
1550	164	12	41195.87	TRY	0.00	failed	insufficient_funds	2025-08-31 10:34:07+00
1551	418	1	31.40	USD	0.38	completed	\N	2025-08-31 10:57:16+00
1552	394	9	11.67	EUR	0.21	completed	\N	2025-08-31 11:44:06+00
1553	468	6	25.05	USD	0.45	completed	\N	2025-08-31 12:28:35+00
1554	320	26	1328.34	USD	21.25	completed	\N	2025-08-31 12:42:45+00
1555	493	58	17.95	EUR	0.27	completed	\N	2025-08-31 13:18:16+00
1556	381	56	500.06	TRY	7.50	completed	\N	2025-08-31 13:33:39+00
1557	498	4	172.70	USD	2.07	completed	\N	2025-08-31 13:35:41+00
1558	1	57	818.19	TRY	12.27	completed	\N	2025-08-31 15:19:25+00
1559	400	57	18.69	USD	0.28	completed	\N	2025-08-31 15:41:52+00
1560	565	38	4505.96	TRY	36.05	completed	\N	2025-08-31 17:32:08+00
1561	181	7	51.24	GBP	0.92	completed	\N	2025-09-01 02:32:36+00
1562	49	38	480.32	USD	3.84	completed	\N	2025-09-01 03:19:53+00
1563	388	17	401.30	USD	8.03	completed	\N	2025-09-01 08:58:52+00
1564	116	1	59.21	USD	0.71	completed	\N	2025-09-01 09:54:09+00
1565	298	56	28.06	USD	0.42	completed	\N	2025-09-01 16:01:42+00
1566	523	38	292.42	EUR	2.34	completed	\N	2025-09-01 22:59:10+00
1567	157	18	460.90	EUR	9.22	completed	\N	2025-09-01 23:39:47+00
1568	285	23	41.29	GBP	0.41	completed	\N	2025-09-02 07:55:50+00
1569	81	11	228.31	USD	3.42	completed	\N	2025-09-02 07:58:31+00
1570	80	23	43.85	USD	0.44	completed	\N	2025-09-02 08:07:10+00
1571	35	23	32.31	EUR	0.32	completed	\N	2025-09-02 09:10:36+00
1572	559	28	3025.38	TRY	48.41	completed	\N	2025-09-02 18:58:59+00
1573	26	56	62.17	USD	0.93	completed	\N	2025-09-03 03:53:49+00
1574	114	53	269.52	EUR	6.74	completed	\N	2025-09-03 04:00:21+00
1575	16	34	162.33	USD	3.25	completed	\N	2025-09-03 05:12:13+00
1576	18	42	583.39	TRY	12.83	completed	\N	2025-09-03 07:02:53+00
1577	213	18	37791.75	TRY	0.00	failed	card_declined	2025-09-03 09:58:14+00
1578	65	51	254.21	USD	6.36	completed	\N	2025-09-03 10:17:32+00
1579	331	56	7.98	USD	0.12	completed	\N	2025-09-03 11:09:36+00
1580	194	17	296.15	USD	5.92	completed	\N	2025-09-03 18:11:43+00
1581	422	41	14.46	USD	0.00	failed	insufficient_funds	2025-09-03 18:12:54+00
1582	348	4	75.33	USD	0.90	completed	\N	2025-09-03 20:55:49+00
1583	187	1	32.79	USD	0.39	completed	\N	2025-09-03 21:35:35+00
1584	535	22	21.16	USD	0.21	completed	\N	2025-09-03 21:43:39+00
1585	444	57	536.27	TRY	8.04	completed	\N	2025-09-04 02:45:36+00
1586	516	2	53.52	USD	0.64	completed	\N	2025-09-04 07:17:32+00
1587	359	42	7.79	USD	0.17	completed	\N	2025-09-04 21:26:29+00
1588	537	1	13.38	EUR	0.16	completed	\N	2025-09-04 23:24:59+00
1589	316	11	1198.01	EUR	0.00	failed	fraud_suspected	2025-09-05 04:16:51+00
1590	88	56	13.75	EUR	0.00	failed	insufficient_funds	2025-09-05 08:17:19+00
1591	555	42	6.13	USD	0.13	completed	\N	2025-09-05 10:18:14+00
1592	28	52	593.53	USD	14.84	completed	\N	2025-09-05 15:00:16+00
1593	418	6	23.15	USD	0.42	completed	\N	2025-09-05 16:12:50+00
1594	585	46	80.51	GBP	0.97	completed	\N	2025-09-05 17:55:38+00
1595	153	36	70.03	GBP	0.56	completed	\N	2025-09-05 23:44:48+00
1596	560	1	50.46	USD	0.61	completed	\N	2025-09-06 03:22:45+00
1597	422	7	26.79	USD	0.48	completed	\N	2025-09-06 05:44:18+00
1598	154	33	92.75	USD	1.86	completed	\N	2025-09-06 06:31:53+00
1599	53	51	61.58	USD	1.54	completed	\N	2025-09-06 06:40:45+00
1600	418	54	140.74	USD	3.52	completed	\N	2025-09-06 09:41:21+00
1601	453	7	2025.68	TRY	36.46	completed	\N	2025-09-06 17:17:22+00
1602	491	43	749.06	TRY	16.48	completed	\N	2025-09-07 02:57:15+00
1603	555	28	480.61	USD	7.69	completed	\N	2025-09-07 03:10:36+00
1604	308	16	827.56	USD	16.55	completed	\N	2025-09-07 06:19:25+00
1605	188	10	124.28	EUR	2.24	completed	\N	2025-09-07 07:36:56+00
1606	428	46	136.26	USD	1.64	completed	\N	2025-09-07 08:33:05+00
1607	223	37	161.02	USD	1.29	completed	\N	2025-09-07 13:54:41+00
1608	490	13	567.92	USD	0.00	failed	limit_exceeded	2025-09-07 14:13:21+00
1609	346	4	1386.58	TRY	16.64	completed	\N	2025-09-07 15:15:30+00
1610	73	5	2929.46	TRY	35.15	completed	\N	2025-09-07 15:17:59+00
1611	563	39	127.59	USD	1.02	completed	\N	2025-09-07 15:40:43+00
1612	66	16	1095.71	EUR	21.91	completed	\N	2025-09-08 05:07:07+00
1613	560	6	31.19	USD	0.56	completed	\N	2025-09-08 10:07:56+00
1614	400	6	41.72	USD	0.75	completed	\N	2025-09-08 10:12:02+00
1615	131	8	28.52	EUR	0.00	failed	card_declined	2025-09-08 11:02:38+00
1616	442	41	10.24	USD	0.23	completed	\N	2025-09-08 20:34:19+00
1617	114	13	812.97	EUR	12.19	completed	\N	2025-09-08 20:48:53+00
1618	198	52	144.28	EUR	3.61	completed	\N	2025-09-08 21:01:00+00
1619	559	21	4265.78	TRY	42.66	completed	\N	2025-09-08 23:08:24+00
1620	235	6	14.93	USD	0.27	completed	\N	2025-09-09 09:07:31+00
1621	559	26	9039.14	TRY	144.63	completed	\N	2025-09-09 10:02:29+00
1622	381	23	2167.87	TRY	21.68	completed	\N	2025-09-09 11:08:48+00
1623	459	4	2984.19	TRY	35.81	completed	\N	2025-09-09 14:41:15+00
1624	507	52	2446.95	TRY	61.17	completed	\N	2025-09-09 14:48:34+00
1625	498	37	57.35	USD	0.46	completed	\N	2025-09-09 14:55:47+00
1626	395	31	106.65	GBP	2.13	completed	\N	2025-09-09 19:51:32+00
1627	576	35	2956.35	TRY	59.13	completed	\N	2025-09-09 19:57:45+00
1628	317	37	152.32	USD	1.22	completed	\N	2025-09-09 23:54:06+00
1629	174	12	277.93	USD	4.17	completed	\N	2025-09-10 02:38:08+00
1630	312	56	962.10	TRY	14.43	completed	\N	2025-09-10 05:19:01+00
1631	161	57	47.12	EUR	0.71	completed	\N	2025-09-10 06:28:43+00
1632	9	33	89.55	EUR	1.79	completed	\N	2025-09-10 13:28:14+00
1633	293	21	55.73	EUR	0.56	completed	\N	2025-09-10 16:57:32+00
1634	80	41	9.77	USD	0.21	completed	\N	2025-09-10 17:49:07+00
1635	267	57	5.34	USD	0.08	completed	\N	2025-09-10 19:23:26+00
1636	404	11	40720.60	TRY	0.00	failed	card_declined	2025-09-10 19:38:00+00
1637	560	2	99.46	USD	1.19	completed	\N	2025-09-10 21:19:54+00
1638	321	51	70.39	EUR	1.76	completed	\N	2025-09-11 02:00:19+00
1639	193	26	14240.66	TRY	227.85	completed	\N	2025-09-11 10:28:33+00
1640	181	43	6.65	GBP	0.15	completed	\N	2025-09-11 13:43:28+00
1641	412	15	654.39	GBP	9.82	completed	\N	2025-09-11 20:21:19+00
1642	170	35	118.46	USD	2.37	completed	\N	2025-09-11 22:17:30+00
1643	188	6	212.32	EUR	3.82	completed	\N	2025-09-11 22:36:29+00
1644	560	26	789.19	USD	12.63	completed	\N	2025-09-11 23:48:42+00
1645	116	56	14.53	USD	0.22	completed	\N	2025-09-12 02:20:35+00
1646	58	6	67.58	GBP	1.22	completed	\N	2025-09-12 07:52:35+00
1647	329	1	28.34	EUR	0.34	completed	\N	2025-09-12 08:08:05+00
1648	569	32	15.41	EUR	0.31	completed	\N	2025-09-12 11:41:29+00
1649	422	41	11.09	USD	0.24	completed	\N	2025-09-12 17:29:20+00
1650	196	8	11.40	GBP	0.00	failed	card_declined	2025-09-12 21:14:10+00
1651	323	41	12.17	EUR	0.27	completed	\N	2025-09-13 04:34:08+00
1652	257	2	1061.69	TRY	12.74	completed	\N	2025-09-13 04:57:11+00
1653	257	22	2548.13	TRY	25.48	completed	\N	2025-09-13 05:45:41+00
1654	368	43	8.71	USD	0.19	completed	\N	2025-09-13 13:59:29+00
1655	47	6	32.02	USD	0.58	completed	\N	2025-09-13 17:14:24+00
1656	77	56	12.14	EUR	0.18	completed	\N	2025-09-13 20:40:37+00
1657	405	56	7.03	USD	0.11	completed	\N	2025-09-13 21:45:35+00
1658	335	33	30.72	EUR	0.00	refunded	\N	2025-09-14 06:40:15+00
1659	117	16	65.58	EUR	1.31	completed	\N	2025-09-14 06:43:31+00
1660	304	4	40.27	USD	0.48	completed	\N	2025-09-14 06:51:22+00
1661	105	32	72.76	EUR	0.00	failed	insufficient_funds	2025-09-14 07:20:11+00
1662	164	9	3480.66	TRY	62.65	completed	\N	2025-09-14 11:55:12+00
1663	3	57	11.70	EUR	0.18	completed	\N	2025-09-14 11:55:44+00
1664	161	29	1174.97	EUR	18.80	completed	\N	2025-09-14 12:50:42+00
1665	237	6	26.09	EUR	0.47	completed	\N	2025-09-14 16:39:58+00
1666	5	1	3735.69	TRY	44.83	completed	\N	2025-09-14 18:31:33+00
1667	438	6	29.80	EUR	0.54	completed	\N	2025-09-14 18:59:19+00
1668	350	6	12.18	USD	0.22	completed	\N	2025-09-15 03:18:00+00
1669	542	27	283.70	USD	4.54	completed	\N	2025-09-15 04:29:16+00
1670	294	16	292.70	USD	5.85	completed	\N	2025-09-15 09:34:02+00
1671	307	57	35.12	USD	0.53	completed	\N	2025-09-15 10:05:23+00
1672	146	56	11.73	EUR	0.18	completed	\N	2025-09-15 17:42:29+00
1673	199	36	107.63	GBP	0.86	completed	\N	2025-09-16 04:20:26+00
1674	372	42	557.37	TRY	12.26	completed	\N	2025-09-16 06:05:55+00
1675	404	4	1699.95	TRY	20.40	completed	\N	2025-09-16 06:16:14+00
1676	1	19	7501.81	TRY	150.04	completed	\N	2025-09-16 09:08:09+00
1677	116	1	35.55	USD	0.43	completed	\N	2025-09-16 09:43:51+00
1678	146	2	33.23	EUR	0.40	completed	\N	2025-09-16 12:09:57+00
1679	428	3	43.97	USD	0.53	completed	\N	2025-09-17 03:57:01+00
1680	51	19	181.34	EUR	3.63	completed	\N	2025-09-17 21:22:04+00
1681	30	57	20.44	USD	0.31	completed	\N	2025-09-17 23:55:38+00
1682	537	8	14.49	EUR	0.26	completed	\N	2025-09-18 02:33:45+00
1683	181	41	7.86	GBP	0.17	completed	\N	2025-09-18 03:41:05+00
1684	154	53	199.78	USD	4.99	completed	\N	2025-09-18 07:28:50+00
1685	181	46	116.06	GBP	1.39	completed	\N	2025-09-18 14:22:17+00
1686	26	54	311.01	USD	0.00	refunded	\N	2025-09-18 16:45:06+00
1687	59	58	432.73	TRY	6.49	completed	\N	2025-09-18 16:54:42+00
1688	78	31	54.99	EUR	0.00	refunded	\N	2025-09-18 18:39:12+00
1689	402	51	1635.92	TRY	40.90	completed	\N	2025-09-18 21:15:26+00
1690	65	41	25.01	USD	0.55	completed	\N	2025-09-19 02:39:14+00
1691	463	20	204.97	GBP	4.10	completed	\N	2025-09-19 03:29:11+00
1692	181	31	42.44	GBP	0.85	completed	\N	2025-09-19 05:13:58+00
1693	320	7	65.84	USD	1.19	completed	\N	2025-09-19 12:20:38+00
1694	468	30	281.25	USD	4.50	completed	\N	2025-09-19 12:28:59+00
1695	181	22	34.82	GBP	0.35	completed	\N	2025-09-20 02:03:16+00
1696	213	59	438.47	TRY	6.58	completed	\N	2025-09-20 03:01:45+00
1697	156	13	19689.66	TRY	0.00	failed	insufficient_funds	2025-09-20 08:39:38+00
1698	263	26	287.42	EUR	4.60	completed	\N	2025-09-20 10:05:35+00
1699	289	49	201.79	GBP	2.42	completed	\N	2025-09-20 10:49:59+00
1700	460	2	2770.93	TRY	33.25	completed	\N	2025-09-20 11:48:24+00
1701	9	57	8.27	EUR	0.00	failed	insufficient_funds	2025-09-20 12:10:40+00
1702	516	33	47.81	USD	0.96	completed	\N	2025-09-20 16:39:39+00
1703	81	27	127.87	USD	2.05	completed	\N	2025-09-20 16:47:42+00
1704	499	58	10.23	EUR	0.15	completed	\N	2025-09-21 02:41:25+00
1705	467	6	4186.55	TRY	75.36	completed	\N	2025-09-21 20:02:18+00
1706	237	24	43.50	EUR	0.44	completed	\N	2025-09-21 22:06:48+00
1707	158	44	8.07	USD	0.18	completed	\N	2025-09-22 01:31:45+00
1708	69	58	737.54	TRY	11.06	completed	\N	2025-09-22 02:04:58+00
1709	543	8	50.72	USD	0.91	completed	\N	2025-09-22 03:50:38+00
1710	222	37	2244.65	TRY	17.96	completed	\N	2025-09-22 05:35:00+00
1711	56	7	39.69	USD	0.71	completed	\N	2025-09-22 08:34:29+00
1712	219	60	23.06	USD	0.35	completed	\N	2025-09-22 12:00:57+00
1713	567	59	765.62	TRY	11.48	completed	\N	2025-09-22 14:14:53+00
1714	237	4	29.36	EUR	0.35	completed	\N	2025-09-22 15:06:38+00
1715	72	39	119.69	EUR	0.96	completed	\N	2025-09-22 18:15:19+00
1716	150	54	5502.76	TRY	137.57	completed	\N	2025-09-22 19:04:23+00
1717	256	32	4993.76	TRY	99.88	completed	\N	2025-09-23 01:40:17+00
1718	417	16	52.92	GBP	1.06	completed	\N	2025-09-23 10:14:22+00
1719	172	14	863.42	USD	12.95	completed	\N	2025-09-23 17:04:30+00
1720	543	16	237.42	USD	4.75	completed	\N	2025-09-23 19:57:02+00
1721	510	7	10.62	USD	0.19	completed	\N	2025-09-23 20:49:03+00
1722	202	35	68.00	EUR	1.36	completed	\N	2025-09-24 01:43:07+00
1723	554	2	1561.20	TRY	18.73	completed	\N	2025-09-24 03:27:36+00
1724	249	55	13.54	USD	0.34	completed	\N	2025-09-24 08:06:16+00
1725	397	10	16.36	USD	0.29	completed	\N	2025-09-24 09:55:32+00
1726	117	8	13.47	EUR	0.24	completed	\N	2025-09-24 12:10:44+00
1727	96	8	28.36	USD	0.51	completed	\N	2025-09-24 14:05:06+00
1728	60	56	35.58	USD	0.53	completed	\N	2025-09-24 16:12:22+00
1729	585	33	29.62	GBP	0.59	completed	\N	2025-09-24 20:19:10+00
1730	96	35	94.49	USD	1.89	completed	\N	2025-09-24 21:18:59+00
1731	543	33	95.10	USD	1.90	completed	\N	2025-09-24 22:09:01+00
1732	348	13	145.06	USD	2.18	completed	\N	2025-09-25 17:19:05+00
1733	316	6	56.06	EUR	1.01	completed	\N	2025-09-25 19:10:31+00
1734	560	22	97.54	USD	0.98	completed	\N	2025-09-25 19:49:02+00
1735	15	3	64.67	USD	0.00	refunded	\N	2025-09-25 21:32:15+00
1736	190	21	2276.68	TRY	22.77	completed	\N	2025-09-26 02:11:35+00
1737	86	3	30.49	GBP	0.37	completed	\N	2025-09-26 04:10:43+00
1738	507	51	1366.02	TRY	34.15	completed	\N	2025-09-26 04:16:50+00
1739	565	41	305.64	TRY	6.72	completed	\N	2025-09-26 09:07:39+00
1740	569	1	52.13	EUR	0.63	completed	\N	2025-09-26 12:58:26+00
1741	303	19	4051.45	TRY	81.03	completed	\N	2025-09-26 17:06:19+00
1742	121	36	73.82	EUR	0.59	completed	\N	2025-09-26 18:03:58+00
1743	547	5	21.63	USD	0.26	completed	\N	2025-09-26 18:06:30+00
1744	418	57	12.74	USD	0.19	completed	\N	2025-09-26 18:32:02+00
1745	340	45	13.29	USD	0.29	completed	\N	2025-09-26 22:08:24+00
1746	498	7	26.25	USD	0.47	completed	\N	2025-09-26 22:29:15+00
1747	516	21	76.69	USD	0.77	completed	\N	2025-09-26 23:46:46+00
1748	569	55	71.95	EUR	1.80	completed	\N	2025-09-26 23:57:30+00
1749	508	7	1671.19	TRY	30.08	completed	\N	2025-09-27 00:08:09+00
1750	410	11	379.47	GBP	5.69	completed	\N	2025-09-27 01:08:47+00
1751	444	48	4323.51	TRY	51.88	completed	\N	2025-09-27 01:37:01+00
1752	47	2	108.31	USD	1.30	completed	\N	2025-09-27 03:15:58+00
1753	174	6	41.33	USD	0.74	completed	\N	2025-09-27 04:12:22+00
1754	1	48	2108.65	TRY	25.30	completed	\N	2025-09-27 04:13:45+00
1755	257	43	524.17	TRY	11.53	completed	\N	2025-09-27 04:52:03+00
1756	161	57	34.63	EUR	0.52	completed	\N	2025-09-27 05:24:40+00
1757	82	13	4353.01	EUR	65.30	completed	\N	2025-09-27 12:53:43+00
1758	511	50	76.99	EUR	0.92	completed	\N	2025-09-27 15:00:20+00
1759	148	7	23.73	GBP	0.43	completed	\N	2025-09-27 18:00:49+00
1760	361	34	85.68	GBP	1.71	completed	\N	2025-09-27 23:21:10+00
1761	421	19	301.63	USD	6.03	completed	\N	2025-09-27 23:26:43+00
1762	214	37	94.48	USD	0.76	completed	\N	2025-09-28 05:50:15+00
1763	531	9	75.83	GBP	1.36	completed	\N	2025-09-28 06:14:11+00
1764	408	56	9.19	USD	0.14	completed	\N	2025-09-28 10:28:09+00
1765	210	7	29.10	USD	0.52	completed	\N	2025-09-28 11:02:18+00
1766	15	56	28.55	USD	0.43	completed	\N	2025-09-28 13:35:54+00
1767	421	6	22.88	USD	0.41	completed	\N	2025-09-28 21:53:37+00
1768	337	57	18.34	USD	0.28	completed	\N	2025-09-28 22:35:33+00
1769	55	41	5.24	EUR	0.12	completed	\N	2025-09-29 03:00:06+00
1770	324	7	36.72	USD	0.66	completed	\N	2025-09-29 04:48:08+00
1771	149	42	18.78	USD	0.00	failed	fraud_suspected	2025-09-29 05:22:26+00
1772	1	33	1951.94	TRY	39.04	completed	\N	2025-09-29 09:52:45+00
1773	537	58	30.38	EUR	0.46	completed	\N	2025-09-29 16:43:23+00
1774	412	11	1004.89	GBP	15.07	completed	\N	2025-09-29 17:48:33+00
1775	256	40	3701.46	TRY	29.61	completed	\N	2025-09-29 23:37:42+00
1776	396	4	24.25	GBP	0.29	completed	\N	2025-09-30 01:38:16+00
1777	320	29	831.91	USD	13.31	completed	\N	2025-09-30 02:53:46+00
1778	162	6	91.11	USD	1.64	completed	\N	2025-09-30 10:03:19+00
1779	392	31	120.06	USD	2.40	completed	\N	2025-09-30 16:32:10+00
1780	449	31	3296.24	TRY	65.92	completed	\N	2025-09-30 19:30:34+00
1781	140	16	214.40	EUR	4.29	completed	\N	2025-09-30 21:05:38+00
1782	15	22	63.18	USD	0.63	completed	\N	2025-10-01 02:34:51+00
1783	559	32	4173.00	TRY	83.46	completed	\N	2025-10-01 05:30:41+00
1784	455	1	90.42	EUR	1.09	completed	\N	2025-10-01 10:17:01+00
1785	561	59	9.88	EUR	0.15	completed	\N	2025-10-01 10:51:34+00
1786	523	26	167.03	EUR	2.67	completed	\N	2025-10-01 12:14:33+00
1787	333	6	43.76	EUR	0.79	completed	\N	2025-10-01 20:45:57+00
1788	139	35	78.04	GBP	1.56	completed	\N	2025-10-01 22:21:20+00
1789	506	37	72.34	USD	0.58	completed	\N	2025-10-02 00:47:58+00
1790	81	38	194.15	USD	1.55	completed	\N	2025-10-02 05:51:46+00
1791	321	21	86.26	EUR	0.86	completed	\N	2025-10-02 10:37:57+00
1792	559	14	6530.72	TRY	97.96	completed	\N	2025-10-02 18:12:51+00
1793	491	21	1736.23	TRY	17.36	completed	\N	2025-10-02 18:47:56+00
1794	349	6	953.06	TRY	17.16	completed	\N	2025-10-02 19:58:43+00
1795	549	6	18.56	GBP	0.33	completed	\N	2025-10-02 20:09:52+00
1796	60	31	13.23	USD	0.26	completed	\N	2025-10-02 20:24:40+00
1797	428	6	57.74	USD	1.04	completed	\N	2025-10-02 22:26:26+00
1798	88	8	43.01	EUR	0.77	completed	\N	2025-10-03 00:54:59+00
1799	71	2	52.27	USD	0.63	completed	\N	2025-10-03 01:52:42+00
1800	494	46	97.08	USD	1.16	completed	\N	2025-10-03 02:24:24+00
1801	146	8	66.99	EUR	1.21	completed	\N	2025-10-03 03:28:55+00
1802	534	42	613.63	TRY	13.50	completed	\N	2025-10-03 03:36:20+00
1803	73	56	913.90	TRY	13.71	completed	\N	2025-10-03 03:46:07+00
1804	499	6	11.64	EUR	0.21	completed	\N	2025-10-03 03:55:46+00
1805	258	1	52.45	USD	0.63	completed	\N	2025-10-03 11:07:46+00
1806	335	1	87.30	EUR	0.00	refunded	\N	2025-10-03 12:14:55+00
1807	139	40	164.58	GBP	1.32	completed	\N	2025-10-03 13:38:36+00
1808	397	17	325.21	USD	6.50	completed	\N	2025-10-03 15:25:39+00
1809	283	9	27.21	USD	0.49	completed	\N	2025-10-03 22:23:07+00
1810	539	41	9.28	EUR	0.20	completed	\N	2025-10-03 22:37:37+00
1811	405	1	47.57	USD	0.57	completed	\N	2025-10-03 23:33:42+00
1812	417	5	22.88	GBP	0.00	failed	insufficient_funds	2025-10-03 23:48:18+00
1813	440	3	50.14	EUR	0.60	completed	\N	2025-10-04 05:17:00+00
1814	576	54	3674.86	TRY	91.87	completed	\N	2025-10-04 06:07:19+00
1815	383	31	82.43	USD	1.65	completed	\N	2025-10-04 08:16:15+00
1816	394	4	132.57	EUR	1.59	completed	\N	2025-10-04 09:10:04+00
1817	85	37	5168.21	TRY	41.35	completed	\N	2025-10-04 10:41:48+00
1818	42	1	1360.15	TRY	16.32	completed	\N	2025-10-04 12:10:29+00
1819	80	9	63.56	USD	1.14	completed	\N	2025-10-04 13:23:22+00
1820	440	6	43.89	EUR	0.79	completed	\N	2025-10-04 17:20:42+00
1821	514	14	11491.32	TRY	172.37	completed	\N	2025-10-04 18:42:09+00
1822	395	3	14.30	GBP	0.17	completed	\N	2025-10-05 05:55:06+00
1823	145	56	25.56	EUR	0.38	completed	\N	2025-10-06 00:43:03+00
1824	306	29	28.20	GBP	0.45	completed	\N	2025-10-06 14:41:24+00
1825	405	56	20.77	USD	0.31	completed	\N	2025-10-06 20:53:34+00
1826	518	14	304.11	USD	0.00	refunded	\N	2025-10-07 02:18:57+00
1827	544	32	74.61	EUR	1.49	completed	\N	2025-10-07 05:04:28+00
1828	494	1	20.09	USD	0.24	completed	\N	2025-10-07 10:56:23+00
1829	81	18	172.32	USD	3.45	completed	\N	2025-10-07 14:57:25+00
1830	559	21	1913.23	TRY	19.13	completed	\N	2025-10-07 16:30:44+00
1831	58	34	43.72	GBP	0.87	completed	\N	2025-10-07 18:24:06+00
1832	336	31	3452.94	TRY	69.06	completed	\N	2025-10-07 19:34:48+00
1833	247	1	43.91	GBP	0.53	completed	\N	2025-10-08 10:53:24+00
1834	169	44	7.48	GBP	0.00	failed	limit_exceeded	2025-10-08 22:37:45+00
1835	81	46	263.63	USD	3.16	completed	\N	2025-10-09 06:00:20+00
1836	374	12	59062.39	TRY	885.94	completed	\N	2025-10-09 08:54:09+00
1837	108	3	39.59	EUR	0.48	completed	\N	2025-10-09 09:14:04+00
1838	1	56	1349.38	TRY	20.24	completed	\N	2025-10-09 14:37:05+00
1839	152	7	45.23	GBP	0.81	completed	\N	2025-10-09 15:34:34+00
1840	404	2	3384.02	TRY	40.61	completed	\N	2025-10-09 15:53:32+00
1841	82	55	137.00	EUR	3.43	completed	\N	2025-10-09 23:00:21+00
1842	162	7	93.52	USD	1.68	completed	\N	2025-10-10 04:02:55+00
1843	563	2	43.13	USD	0.52	completed	\N	2025-10-10 11:27:15+00
1844	559	6	512.47	TRY	9.22	completed	\N	2025-10-10 16:29:40+00
1845	81	27	156.39	USD	2.50	completed	\N	2025-10-10 21:12:50+00
1846	310	3	31.03	EUR	0.37	completed	\N	2025-10-11 05:04:42+00
1847	174	57	13.37	USD	0.20	completed	\N	2025-10-11 16:03:58+00
1848	162	59	51.07	USD	0.77	completed	\N	2025-10-11 16:25:16+00
1849	405	1	30.84	USD	0.37	completed	\N	2025-10-11 23:41:57+00
1850	336	36	2892.13	TRY	23.14	completed	\N	2025-10-12 04:08:16+00
1851	49	12	1029.38	USD	0.00	refunded	\N	2025-10-12 07:52:07+00
1852	493	27	208.86	EUR	3.34	completed	\N	2025-10-12 07:54:55+00
1853	461	42	13.13	USD	0.29	completed	\N	2025-10-12 09:45:33+00
1854	560	6	32.61	USD	0.00	failed	fraud_suspected	2025-10-12 10:32:51+00
1855	117	43	12.13	EUR	0.27	completed	\N	2025-10-12 12:45:57+00
1856	10	19	9815.59	TRY	0.00	failed	fraud_suspected	2025-10-12 18:09:26+00
1857	117	21	49.78	EUR	0.50	completed	\N	2025-10-12 18:19:23+00
1858	121	2	49.87	EUR	0.60	completed	\N	2025-10-12 19:28:54+00
1859	550	52	57.57	EUR	1.44	completed	\N	2025-10-12 23:13:55+00
1860	547	2	37.32	USD	0.45	completed	\N	2025-10-13 00:44:46+00
1861	417	31	42.84	GBP	0.86	completed	\N	2025-10-13 09:01:18+00
1862	517	21	67.80	USD	0.68	completed	\N	2025-10-13 10:57:21+00
1863	174	37	95.12	USD	0.76	completed	\N	2025-10-13 12:40:23+00
1864	381	34	2929.76	TRY	58.60	completed	\N	2025-10-13 15:48:33+00
1865	181	39	65.24	GBP	0.52	completed	\N	2025-10-13 23:47:06+00
1866	106	1	18.65	USD	0.22	completed	\N	2025-10-14 11:25:13+00
1867	109	4	41.10	USD	0.49	completed	\N	2025-10-14 12:37:31+00
1868	73	6	1239.26	TRY	22.31	completed	\N	2025-10-14 16:00:13+00
1869	36	32	189.60	USD	3.79	completed	\N	2025-10-14 16:49:38+00
1870	104	27	68.23	USD	1.09	completed	\N	2025-10-15 03:28:00+00
1871	18	21	1611.70	TRY	16.12	completed	\N	2025-10-15 14:43:26+00
1872	316	22	63.21	EUR	0.63	completed	\N	2025-10-15 16:08:54+00
1873	394	57	13.03	EUR	0.20	completed	\N	2025-10-16 00:50:52+00
1874	208	7	52.19	USD	0.94	completed	\N	2025-10-16 01:09:09+00
1875	86	6	32.66	GBP	0.59	completed	\N	2025-10-16 01:27:19+00
1876	337	10	24.63	USD	0.44	completed	\N	2025-10-16 04:13:46+00
1877	394	50	90.56	EUR	1.09	completed	\N	2025-10-16 09:20:44+00
1878	117	18	369.45	EUR	7.39	completed	\N	2025-10-16 13:34:50+00
1879	375	20	1075.46	USD	0.00	failed	limit_exceeded	2025-10-16 17:14:37+00
1880	60	59	15.76	USD	0.24	completed	\N	2025-10-16 19:51:58+00
1881	207	56	2717.23	TRY	40.76	completed	\N	2025-10-17 13:50:06+00
1882	395	41	13.81	GBP	0.30	completed	\N	2025-10-17 17:33:55+00
1883	323	9	38.55	EUR	0.69	completed	\N	2025-10-17 20:37:27+00
1884	506	2	24.67	USD	0.30	completed	\N	2025-10-18 06:07:00+00
1885	56	6	12.95	USD	0.23	completed	\N	2025-10-18 12:21:56+00
1886	444	46	2208.80	TRY	26.51	completed	\N	2025-10-18 21:11:41+00
1887	106	27	595.30	USD	9.52	completed	\N	2025-10-18 22:05:52+00
1888	115	24	2248.71	TRY	22.49	completed	\N	2025-10-18 23:23:43+00
1889	564	10	31.68	EUR	0.57	completed	\N	2025-10-19 00:40:04+00
1890	394	11	172.32	EUR	2.58	completed	\N	2025-10-19 02:35:10+00
1891	150	59	588.80	TRY	0.00	failed	insufficient_funds	2025-10-19 03:36:38+00
1892	105	11	238.16	EUR	3.57	completed	\N	2025-10-19 05:08:17+00
1893	350	37	114.03	USD	0.91	completed	\N	2025-10-19 05:41:19+00
1894	537	39	157.47	EUR	1.26	completed	\N	2025-10-19 08:29:52+00
1895	278	3	31.66	USD	0.38	completed	\N	2025-10-19 09:35:58+00
1896	279	36	96.84	USD	0.77	completed	\N	2025-10-19 10:26:40+00
1897	139	21	29.33	GBP	0.29	completed	\N	2025-10-19 16:48:19+00
1898	56	7	31.20	USD	0.56	completed	\N	2025-10-20 00:53:20+00
1899	439	48	181.53	USD	2.18	completed	\N	2025-10-20 01:30:32+00
1900	280	2	50.01	EUR	0.00	refunded	\N	2025-10-20 06:21:59+00
1901	163	7	902.14	TRY	16.24	completed	\N	2025-10-20 09:00:32+00
1902	56	59	17.65	USD	0.26	completed	\N	2025-10-20 11:42:24+00
1903	266	45	13.09	EUR	0.29	completed	\N	2025-10-20 12:27:44+00
1904	1	26	40580.47	TRY	649.29	completed	\N	2025-10-20 15:35:18+00
1905	247	5	32.11	GBP	0.39	completed	\N	2025-10-20 23:47:00+00
1906	194	2	42.70	USD	0.51	completed	\N	2025-10-21 03:09:50+00
1907	280	1	16.15	EUR	0.19	completed	\N	2025-10-21 07:34:03+00
1908	515	42	20.24	USD	0.45	completed	\N	2025-10-21 21:22:28+00
1909	440	57	14.21	EUR	0.21	completed	\N	2025-10-21 22:02:09+00
1910	163	42	441.30	TRY	9.71	completed	\N	2025-10-21 22:50:59+00
1911	56	12	81.96	USD	0.00	refunded	\N	2025-10-22 02:11:40+00
1912	174	1	55.55	USD	0.67	completed	\N	2025-10-22 05:16:06+00
1913	51	12	464.63	EUR	6.97	completed	\N	2025-10-22 05:35:58+00
1914	233	25	2255.65	TRY	22.56	completed	\N	2025-10-22 07:08:55+00
1915	9	33	65.48	EUR	1.31	completed	\N	2025-10-22 15:57:11+00
1916	162	57	35.06	USD	0.53	completed	\N	2025-10-22 17:22:21+00
1917	185	57	1263.52	TRY	18.95	completed	\N	2025-10-22 19:41:44+00
1918	157	6	44.91	EUR	0.81	completed	\N	2025-10-23 00:19:38+00
1919	169	9	23.51	GBP	0.42	completed	\N	2025-10-23 01:55:38+00
1920	164	52	10013.65	TRY	250.34	completed	\N	2025-10-23 09:04:11+00
1921	152	2	63.49	GBP	0.76	completed	\N	2025-10-23 11:39:01+00
1922	412	40	155.92	GBP	1.25	completed	\N	2025-10-23 12:38:01+00
1923	247	9	21.37	GBP	0.38	completed	\N	2025-10-23 16:30:03+00
1924	455	5	51.93	EUR	0.62	completed	\N	2025-10-23 17:50:47+00
1925	251	6	33.49	USD	0.60	completed	\N	2025-10-23 18:12:50+00
1926	416	8	26.49	USD	0.48	completed	\N	2025-10-23 19:38:21+00
1927	411	11	356.56	EUR	5.35	completed	\N	2025-10-24 01:48:54+00
1928	96	16	157.53	USD	3.15	completed	\N	2025-10-24 07:30:52+00
1929	560	6	23.75	USD	0.43	completed	\N	2025-10-24 10:18:49+00
1930	30	10	50.52	USD	0.91	completed	\N	2025-10-24 13:30:40+00
1931	308	1	35.04	USD	0.42	completed	\N	2025-10-24 16:06:47+00
1932	370	47	6280.50	TRY	75.37	completed	\N	2025-10-24 16:20:42+00
1933	175	26	369.30	USD	5.91	completed	\N	2025-10-24 16:24:39+00
1934	366	44	18.18	USD	0.40	completed	\N	2025-10-24 16:33:51+00
1935	324	2	28.72	USD	0.34	completed	\N	2025-10-25 02:36:42+00
1936	191	22	81.80	USD	0.82	completed	\N	2025-10-25 03:23:40+00
1937	264	56	125.85	USD	1.89	completed	\N	2025-10-25 07:23:25+00
1938	280	49	58.82	EUR	0.71	completed	\N	2025-10-25 10:07:45+00
1939	188	53	102.22	EUR	2.56	completed	\N	2025-10-25 15:06:08+00
1940	361	21	114.94	GBP	1.15	completed	\N	2025-10-25 15:53:16+00
1941	559	8	1618.05	TRY	29.12	completed	\N	2025-10-25 16:28:23+00
1942	394	6	17.26	EUR	0.31	completed	\N	2025-10-25 17:15:56+00
1943	460	21	1848.40	TRY	18.48	completed	\N	2025-10-25 20:13:22+00
1944	101	26	566.87	EUR	9.07	completed	\N	2025-10-25 22:42:08+00
1945	150	11	8336.58	TRY	125.05	completed	\N	2025-10-25 22:50:54+00
1946	559	16	11231.97	TRY	224.64	completed	\N	2025-10-26 10:16:47+00
1947	379	37	75.03	USD	0.60	completed	\N	2025-10-26 11:25:33+00
1948	191	51	205.28	USD	5.13	completed	\N	2025-10-26 11:58:25+00
1949	375	36	118.34	USD	0.95	completed	\N	2025-10-26 14:11:18+00
1950	99	57	723.68	TRY	10.86	completed	\N	2025-10-26 16:57:07+00
1951	494	8	22.60	USD	0.41	completed	\N	2025-10-26 19:22:48+00
1952	110	3	68.04	EUR	0.82	completed	\N	2025-10-27 02:49:52+00
1953	509	40	131.28	EUR	1.05	completed	\N	2025-10-27 04:01:40+00
1954	476	56	18.34	EUR	0.00	failed	insufficient_funds	2025-10-27 13:12:37+00
1955	329	21	60.06	EUR	0.60	completed	\N	2025-10-27 14:01:21+00
1956	516	6	53.25	USD	0.96	completed	\N	2025-10-27 23:04:44+00
1957	99	60	817.06	TRY	12.26	completed	\N	2025-10-28 00:36:15+00
1958	176	56	268.17	TRY	4.02	completed	\N	2025-10-28 10:53:51+00
1959	3	22	74.71	EUR	0.75	completed	\N	2025-10-28 11:26:24+00
1960	554	23	1923.51	TRY	19.24	completed	\N	2025-10-28 17:01:52+00
1961	119	3	34.02	EUR	0.41	completed	\N	2025-10-29 02:14:21+00
1962	51	27	182.21	EUR	2.92	completed	\N	2025-10-29 04:15:26+00
1963	171	1	61.97	EUR	0.74	completed	\N	2025-10-29 04:58:33+00
1964	508	43	878.89	TRY	19.34	completed	\N	2025-10-29 12:31:08+00
1965	283	55	20.22	USD	0.51	completed	\N	2025-10-29 13:59:31+00
1966	512	48	161.19	USD	1.93	completed	\N	2025-10-29 17:56:16+00
1967	420	5	25.35	EUR	0.30	completed	\N	2025-10-29 19:09:17+00
1968	565	7	770.13	TRY	13.86	completed	\N	2025-10-29 23:35:10+00
1969	531	22	118.33	GBP	1.18	completed	\N	2025-10-30 02:04:04+00
1970	491	5	1588.00	TRY	19.06	completed	\N	2025-10-30 04:59:10+00
1971	467	15	43282.82	TRY	649.24	completed	\N	2025-10-30 08:13:03+00
1972	560	20	567.87	USD	11.36	completed	\N	2025-10-30 08:48:53+00
1973	18	23	3369.41	TRY	33.69	completed	\N	2025-10-30 19:34:57+00
1974	200	16	292.36	USD	5.85	completed	\N	2025-10-30 19:42:18+00
1975	417	11	316.29	GBP	4.74	completed	\N	2025-10-30 20:02:01+00
1976	444	26	40360.28	TRY	0.00	failed	fraud_suspected	2025-10-30 20:36:31+00
1977	2	16	1161.83	EUR	23.24	completed	\N	2025-10-31 01:20:49+00
1978	494	6	43.59	USD	0.78	completed	\N	2025-10-31 03:27:19+00
1979	470	57	11.86	USD	0.18	completed	\N	2025-10-31 03:30:03+00
1980	454	4	29.80	GBP	0.36	completed	\N	2025-10-31 08:04:12+00
1981	164	27	24000.76	TRY	384.01	completed	\N	2025-10-31 09:25:30+00
1982	72	8	20.95	EUR	0.38	completed	\N	2025-10-31 16:01:53+00
1983	514	26	8244.27	TRY	0.00	refunded	\N	2025-10-31 20:25:33+00
1984	219	59	52.94	USD	0.79	completed	\N	2025-10-31 20:27:52+00
1985	396	6	21.35	GBP	0.38	completed	\N	2025-10-31 23:05:27+00
1986	164	16	16572.13	TRY	331.44	completed	\N	2025-10-31 23:15:41+00
1987	563	59	9.27	USD	0.14	completed	\N	2025-11-01 00:05:15+00
1988	267	5	20.29	USD	0.24	completed	\N	2025-11-01 04:08:04+00
1989	44	6	598.68	TRY	10.78	completed	\N	2025-11-01 05:10:17+00
1990	375	2	97.14	USD	1.17	completed	\N	2025-11-01 06:44:01+00
1991	518	6	86.40	USD	1.56	completed	\N	2025-11-01 15:59:20+00
1992	185	28	22352.45	TRY	357.64	completed	\N	2025-11-01 18:07:25+00
1993	106	6	21.62	USD	0.39	completed	\N	2025-11-01 18:11:45+00
1994	161	21	121.14	EUR	1.21	completed	\N	2025-11-01 21:05:31+00
1995	9	16	480.92	EUR	0.00	failed	insufficient_funds	2025-11-01 23:22:10+00
1996	200	13	299.28	USD	4.49	completed	\N	2025-11-02 07:02:51+00
1997	175	16	184.82	USD	3.70	completed	\N	2025-11-02 09:27:35+00
1998	120	26	276.82	EUR	4.43	completed	\N	2025-11-02 10:48:56+00
1999	515	7	158.57	USD	2.85	completed	\N	2025-11-02 11:29:37+00
2000	175	7	29.66	USD	0.53	completed	\N	2025-11-02 11:53:04+00
2001	418	41	13.38	USD	0.29	completed	\N	2025-11-02 12:56:51+00
2002	419	23	30.34	EUR	0.30	completed	\N	2025-11-02 16:24:24+00
2003	328	41	16.42	EUR	0.36	completed	\N	2025-11-02 16:27:36+00
2004	340	9	43.00	USD	0.77	completed	\N	2025-11-02 18:11:39+00
2005	70	7	80.01	EUR	0.00	failed	limit_exceeded	2025-11-02 22:00:05+00
2006	453	50	2607.24	TRY	31.29	completed	\N	2025-11-03 05:29:26+00
2007	394	22	97.54	EUR	0.98	completed	\N	2025-11-03 17:06:48+00
2008	460	52	4386.52	TRY	109.66	completed	\N	2025-11-03 19:58:52+00
2009	561	2	28.72	EUR	0.00	failed	insufficient_funds	2025-11-04 03:56:17+00
2010	185	1	1769.09	TRY	21.23	completed	\N	2025-11-04 07:07:29+00
2011	536	7	32.54	USD	0.59	completed	\N	2025-11-04 11:34:51+00
2012	361	23	46.17	GBP	0.46	completed	\N	2025-11-04 14:37:30+00
2013	72	5	40.08	EUR	0.48	completed	\N	2025-11-04 19:33:57+00
2014	565	9	1071.19	TRY	19.28	completed	\N	2025-11-04 20:18:40+00
2015	382	25	76.91	GBP	0.77	completed	\N	2025-11-04 22:46:11+00
2016	137	10	45.50	EUR	0.82	completed	\N	2025-11-05 01:02:52+00
2017	529	6	40.41	EUR	0.00	failed	fraud_suspected	2025-11-05 01:08:41+00
2018	65	26	243.30	USD	3.89	completed	\N	2025-11-05 01:45:29+00
2019	529	2	114.38	EUR	1.37	completed	\N	2025-11-05 02:12:31+00
2020	361	4	27.42	GBP	0.33	completed	\N	2025-11-05 02:49:00+00
2021	570	1	871.21	TRY	0.00	refunded	\N	2025-11-05 06:47:55+00
2022	103	29	156.46	EUR	2.50	completed	\N	2025-11-05 09:33:18+00
2023	233	59	697.07	TRY	10.46	completed	\N	2025-11-05 12:26:31+00
2024	223	1	26.60	USD	0.32	completed	\N	2025-11-05 20:13:51+00
2025	477	1	26.29	USD	0.32	completed	\N	2025-11-05 21:13:30+00
2026	302	1	37.96	EUR	0.46	completed	\N	2025-11-05 23:03:51+00
2027	455	39	202.15	EUR	1.62	completed	\N	2025-11-05 23:24:59+00
2028	444	1	6519.30	TRY	78.23	completed	\N	2025-11-05 23:45:47+00
2029	160	8	40.59	USD	0.73	completed	\N	2025-11-05 23:49:13+00
2030	163	12	16185.97	TRY	242.79	completed	\N	2025-11-06 07:45:31+00
2031	323	10	37.51	EUR	0.68	completed	\N	2025-11-06 09:47:36+00
2032	472	51	76.70	EUR	1.92	completed	\N	2025-11-06 11:53:21+00
2033	313	48	33.89	EUR	0.41	completed	\N	2025-11-06 13:48:36+00
2034	172	21	90.03	USD	0.90	completed	\N	2025-11-06 16:18:24+00
2035	319	7	42.37	EUR	0.76	completed	\N	2025-11-06 17:46:51+00
2036	454	14	476.22	GBP	7.14	completed	\N	2025-11-06 20:29:37+00
2037	6	52	92.30	USD	2.31	completed	\N	2025-11-06 23:31:31+00
2038	77	36	70.58	EUR	0.56	completed	\N	2025-11-07 01:23:58+00
2039	194	8	76.08	USD	1.37	completed	\N	2025-11-07 12:48:25+00
2040	107	20	282.79	USD	5.66	completed	\N	2025-11-07 15:45:16+00
2041	409	37	90.50	EUR	0.72	completed	\N	2025-11-07 18:22:18+00
2042	411	2	24.49	EUR	0.29	completed	\N	2025-11-08 00:51:08+00
2043	395	23	63.68	GBP	0.64	completed	\N	2025-11-08 04:30:22+00
2044	83	23	51.06	EUR	0.51	completed	\N	2025-11-08 04:43:49+00
2045	410	6	22.84	GBP	0.41	completed	\N	2025-11-08 05:00:24+00
2046	175	32	27.93	USD	0.56	completed	\N	2025-11-08 07:48:36+00
2047	303	3	3217.96	TRY	38.62	completed	\N	2025-11-08 10:29:01+00
2048	388	8	44.47	USD	0.80	completed	\N	2025-11-08 10:53:42+00
2049	11	2	34.85	USD	0.42	completed	\N	2025-11-08 14:06:27+00
2050	317	13	401.73	USD	6.03	completed	\N	2025-11-08 19:04:50+00
2051	408	21	36.59	USD	0.37	completed	\N	2025-11-08 19:19:19+00
2052	241	32	6145.27	TRY	122.91	completed	\N	2025-11-08 20:41:52+00
2053	522	1	80.25	EUR	0.00	failed	insufficient_funds	2025-11-08 23:16:54+00
2054	217	8	113.97	EUR	2.05	completed	\N	2025-11-09 01:29:55+00
2055	527	12	301.40	USD	4.52	completed	\N	2025-11-09 04:01:40+00
2056	524	12	324.56	EUR	4.87	completed	\N	2025-11-09 06:07:54+00
2057	327	6	1362.85	TRY	24.53	completed	\N	2025-11-09 06:14:52+00
2058	393	46	40.22	EUR	0.48	completed	\N	2025-11-09 09:14:20+00
2059	188	18	457.42	EUR	0.00	failed	fraud_suspected	2025-11-09 13:49:26+00
2060	15	26	197.78	USD	0.00	refunded	\N	2025-11-09 16:03:19+00
2061	514	21	2426.13	TRY	24.26	completed	\N	2025-11-09 16:18:51+00
2062	88	39	67.83	EUR	0.54	completed	\N	2025-11-09 16:51:11+00
2063	418	31	58.86	USD	1.18	completed	\N	2025-11-09 18:58:56+00
2064	291	1	39.34	GBP	0.47	completed	\N	2025-11-09 19:33:14+00
2065	188	29	547.81	EUR	8.76	completed	\N	2025-11-10 14:37:57+00
2066	381	26	7269.16	TRY	116.31	completed	\N	2025-11-10 18:24:52+00
2067	161	15	1209.63	EUR	18.14	completed	\N	2025-11-10 18:47:52+00
2068	191	7	61.88	USD	1.11	completed	\N	2025-11-10 23:27:16+00
2069	35	26	433.54	EUR	6.94	completed	\N	2025-11-10 23:55:53+00
2070	161	1	130.15	EUR	1.56	completed	\N	2025-11-11 01:39:17+00
2071	477	1	74.92	USD	0.90	completed	\N	2025-11-11 01:47:11+00
2072	148	36	31.85	GBP	0.25	completed	\N	2025-11-11 05:45:20+00
2073	320	16	502.72	USD	10.05	completed	\N	2025-11-11 10:18:08+00
2074	59	35	2998.15	TRY	59.96	completed	\N	2025-11-11 10:51:21+00
2075	489	2	57.19	GBP	0.69	completed	\N	2025-11-11 11:41:46+00
2076	157	2	23.07	EUR	0.28	completed	\N	2025-11-11 12:19:12+00
2077	57	38	87.99	GBP	0.70	completed	\N	2025-11-11 12:31:31+00
2078	9	47	76.96	EUR	0.92	completed	\N	2025-11-11 14:55:44+00
2079	549	4	41.29	GBP	0.50	completed	\N	2025-11-11 19:18:17+00
2080	498	13	372.82	USD	5.59	completed	\N	2025-11-12 00:24:48+00
2081	175	17	388.70	USD	7.77	completed	\N	2025-11-12 01:48:08+00
2082	207	6	6163.60	TRY	110.94	completed	\N	2025-11-12 02:02:57+00
2083	140	5	38.69	EUR	0.46	completed	\N	2025-11-12 04:32:44+00
2084	220	1	28.57	USD	0.34	completed	\N	2025-11-12 08:40:05+00
2085	401	6	35.62	EUR	0.64	completed	\N	2025-11-12 18:20:21+00
2086	163	35	7064.85	TRY	141.30	completed	\N	2025-11-12 19:44:11+00
2087	164	6	2714.26	TRY	48.86	completed	\N	2025-11-12 20:08:19+00
2088	420	35	88.47	EUR	1.77	completed	\N	2025-11-12 20:28:18+00
2089	264	11	456.96	USD	6.85	completed	\N	2025-11-13 00:46:32+00
2090	560	18	1298.62	USD	0.00	failed	fraud_suspected	2025-11-13 02:53:21+00
2091	20	58	11.90	EUR	0.18	completed	\N	2025-11-13 05:19:37+00
2092	560	46	139.97	USD	0.00	refunded	\N	2025-11-13 08:04:42+00
2093	547	1	68.23	USD	0.82	completed	\N	2025-11-13 08:44:38+00
2094	96	30	1591.57	USD	25.47	completed	\N	2025-11-13 09:29:08+00
2095	537	46	111.52	EUR	1.34	completed	\N	2025-11-13 09:43:51+00
2096	349	42	1297.66	TRY	28.55	completed	\N	2025-11-13 14:10:02+00
2097	510	10	22.76	USD	0.41	completed	\N	2025-11-13 15:42:48+00
2098	175	6	34.94	USD	0.63	completed	\N	2025-11-13 21:24:20+00
2099	202	48	42.63	EUR	0.51	completed	\N	2025-11-13 21:35:08+00
2100	510	57	12.57	USD	0.19	completed	\N	2025-11-13 22:41:37+00
2101	412	10	55.48	GBP	1.00	completed	\N	2025-11-13 23:16:39+00
2102	529	27	745.93	EUR	11.93	completed	\N	2025-11-14 02:53:04+00
2103	472	25	93.89	EUR	0.94	completed	\N	2025-11-14 04:01:53+00
2104	39	1	107.69	USD	1.29	completed	\N	2025-11-14 05:09:02+00
2105	533	10	56.60	GBP	1.02	completed	\N	2025-11-14 05:14:24+00
2106	376	47	381.17	GBP	0.00	failed	insufficient_funds	2025-11-14 11:39:54+00
2107	143	1	50.47	GBP	0.61	completed	\N	2025-11-14 15:20:03+00
2108	563	41	12.43	USD	0.00	failed	insufficient_funds	2025-11-14 18:31:28+00
2109	394	23	27.28	EUR	0.27	completed	\N	2025-11-14 20:47:11+00
2110	409	43	10.36	EUR	0.23	completed	\N	2025-11-15 05:58:13+00
2111	543	1	44.61	USD	0.54	completed	\N	2025-11-15 10:47:57+00
2112	565	25	2167.00	TRY	21.67	completed	\N	2025-11-16 08:43:32+00
2113	536	25	40.57	USD	0.41	completed	\N	2025-11-16 09:49:05+00
2114	541	51	5687.65	TRY	142.19	completed	\N	2025-11-16 16:14:11+00
2115	439	26	113.86	USD	1.82	completed	\N	2025-11-16 18:30:14+00
2116	412	11	559.85	GBP	8.40	completed	\N	2025-11-16 20:17:06+00
2117	255	2	32.08	USD	0.38	completed	\N	2025-11-17 05:27:09+00
2118	321	7	51.85	EUR	0.93	completed	\N	2025-11-17 06:27:30+00
2119	327	4	1417.73	TRY	17.01	completed	\N	2025-11-17 13:41:02+00
2120	72	2	48.16	EUR	0.58	completed	\N	2025-11-17 15:48:34+00
2121	570	1	4264.36	TRY	51.17	completed	\N	2025-11-17 16:59:05+00
2122	2	1	40.95	EUR	0.49	completed	\N	2025-11-18 06:32:13+00
2123	372	42	371.07	TRY	8.16	completed	\N	2025-11-18 08:07:13+00
2124	174	56	16.52	USD	0.25	completed	\N	2025-11-18 09:05:09+00
2125	59	56	694.20	TRY	10.41	completed	\N	2025-11-18 10:32:28+00
2126	565	8	1483.73	TRY	26.71	completed	\N	2025-11-18 12:14:55+00
2127	335	2	80.92	EUR	0.97	completed	\N	2025-11-18 16:00:31+00
2128	9	31	88.70	EUR	1.77	completed	\N	2025-11-18 17:09:29+00
2129	241	4	2184.72	TRY	0.00	refunded	\N	2025-11-19 00:22:16+00
2130	280	34	55.24	EUR	0.00	refunded	\N	2025-11-19 07:39:43+00
2131	416	31	57.46	USD	1.15	completed	\N	2025-11-19 09:12:44+00
2132	533	16	164.59	GBP	3.29	completed	\N	2025-11-19 12:13:19+00
2133	191	43	23.75	USD	0.52	completed	\N	2025-11-19 13:43:05+00
2134	190	46	10213.38	TRY	0.00	failed	insufficient_funds	2025-11-19 13:50:16+00
2135	374	16	17383.42	TRY	347.67	completed	\N	2025-11-19 17:21:25+00
2136	518	56	15.19	USD	0.23	completed	\N	2025-11-19 22:41:12+00
2137	324	31	128.97	USD	2.58	completed	\N	2025-11-20 02:04:26+00
2138	379	13	2076.56	USD	31.15	completed	\N	2025-11-20 04:23:39+00
2139	72	45	10.58	EUR	0.23	completed	\N	2025-11-20 04:48:20+00
2140	323	57	21.74	EUR	0.33	completed	\N	2025-11-20 09:38:39+00
2141	460	6	1522.85	TRY	27.41	completed	\N	2025-11-20 09:51:17+00
2142	15	21	47.63	USD	0.48	completed	\N	2025-11-20 10:53:04+00
2143	248	6	50.34	USD	0.91	completed	\N	2025-11-20 13:56:15+00
2144	106	43	21.15	USD	0.47	completed	\N	2025-11-21 05:27:09+00
2145	356	21	25.85	GBP	0.26	completed	\N	2025-11-21 08:53:38+00
2146	459	1	4027.97	TRY	48.34	completed	\N	2025-11-21 09:56:18+00
2147	26	37	235.84	USD	1.89	completed	\N	2025-11-21 13:17:51+00
2148	59	56	812.40	TRY	12.19	completed	\N	2025-11-21 14:36:08+00
2149	206	28	297.99	USD	4.77	completed	\N	2025-11-21 16:24:56+00
2150	259	2	41.79	EUR	0.50	completed	\N	2025-11-21 16:55:50+00
2151	559	20	19430.23	TRY	388.60	completed	\N	2025-11-21 19:08:09+00
2152	365	8	22.52	EUR	0.41	completed	\N	2025-11-21 19:42:17+00
2153	446	1	162.54	USD	1.95	completed	\N	2025-11-22 11:07:29+00
2154	84	4	1970.93	TRY	23.65	completed	\N	2025-11-22 13:29:17+00
2155	81	16	136.18	USD	2.72	completed	\N	2025-11-22 15:00:16+00
2156	174	56	29.75	USD	0.45	completed	\N	2025-11-23 01:14:23+00
2157	321	9	30.59	EUR	0.55	completed	\N	2025-11-23 03:03:23+00
2158	538	46	798.92	TRY	9.59	completed	\N	2025-11-23 05:43:41+00
2159	401	13	451.53	EUR	6.77	completed	\N	2025-11-23 20:55:16+00
2160	191	46	97.98	USD	1.18	completed	\N	2025-11-23 23:08:15+00
2161	362	32	180.14	USD	3.60	completed	\N	2025-11-24 03:12:25+00
2162	181	1	13.99	GBP	0.17	completed	\N	2025-11-24 03:46:21+00
2163	185	51	3716.77	TRY	92.92	completed	\N	2025-11-24 05:07:56+00
2164	338	12	389.56	EUR	5.84	completed	\N	2025-11-24 05:51:15+00
2165	518	31	122.41	USD	2.45	completed	\N	2025-11-24 08:56:09+00
2166	263	6	104.35	EUR	1.88	completed	\N	2025-11-24 10:04:02+00
2167	561	21	115.28	EUR	1.15	completed	\N	2025-11-24 13:46:32+00
2168	71	6	37.77	USD	0.68	completed	\N	2025-11-24 15:38:18+00
2169	420	18	370.08	EUR	7.40	completed	\N	2025-11-25 03:44:32+00
2170	178	6	35.55	EUR	0.64	completed	\N	2025-11-25 06:21:08+00
2171	232	38	68.34	USD	0.55	completed	\N	2025-11-25 08:23:28+00
2172	169	6	97.50	GBP	1.76	completed	\N	2025-11-25 09:02:58+00
2173	1	2	1152.89	TRY	13.83	completed	\N	2025-11-25 10:39:48+00
2174	322	23	45.84	EUR	0.46	completed	\N	2025-11-25 10:51:52+00
2175	459	52	8450.72	TRY	211.27	completed	\N	2025-11-25 11:59:12+00
2176	216	36	84.87	GBP	0.68	completed	\N	2025-11-25 12:29:37+00
2177	3	3	18.02	EUR	0.22	completed	\N	2025-11-25 13:14:38+00
2178	571	10	29.25	EUR	0.53	completed	\N	2025-11-25 19:34:01+00
2179	74	37	98.88	EUR	0.79	completed	\N	2025-11-25 20:49:30+00
2180	119	5	16.36	EUR	0.20	completed	\N	2025-11-25 21:05:51+00
2181	241	6	1659.52	TRY	29.87	completed	\N	2025-11-25 22:01:03+00
2182	498	27	1076.73	USD	0.00	refunded	\N	2025-11-25 22:36:15+00
2183	8	12	53823.40	TRY	0.00	failed	limit_exceeded	2025-11-26 00:32:36+00
2184	191	11	330.01	USD	4.95	completed	\N	2025-11-26 01:29:58+00
2185	417	57	13.96	GBP	0.21	completed	\N	2025-11-26 05:17:59+00
2186	491	10	946.48	TRY	17.04	completed	\N	2025-11-26 10:44:26+00
2187	169	2	44.32	GBP	0.53	completed	\N	2025-11-26 12:09:50+00
2188	451	11	234.67	USD	3.52	completed	\N	2025-11-26 13:42:31+00
2189	512	47	163.01	USD	0.00	refunded	\N	2025-11-26 16:29:25+00
2190	529	31	90.36	EUR	1.81	completed	\N	2025-11-26 16:49:40+00
2191	190	13	11070.79	TRY	166.06	completed	\N	2025-11-26 18:06:57+00
2192	467	6	1655.35	TRY	29.80	completed	\N	2025-11-26 18:13:15+00
2193	181	42	4.96	GBP	0.11	completed	\N	2025-11-27 06:09:14+00
2194	242	10	37.32	USD	0.67	completed	\N	2025-11-27 07:34:39+00
2195	96	16	130.04	USD	2.60	completed	\N	2025-11-27 08:17:07+00
2196	512	22	45.59	USD	0.46	completed	\N	2025-11-27 11:50:42+00
2197	249	6	47.35	USD	0.85	completed	\N	2025-11-27 12:06:16+00
2198	18	38	2251.78	TRY	18.01	completed	\N	2025-11-27 17:01:39+00
2199	206	33	78.45	USD	1.57	completed	\N	2025-11-27 19:18:36+00
2200	457	35	34.12	GBP	0.68	completed	\N	2025-11-27 20:13:47+00
2201	444	43	512.48	TRY	11.27	completed	\N	2025-11-27 21:08:20+00
2202	544	36	94.43	EUR	0.76	completed	\N	2025-11-28 07:46:57+00
2203	198	19	130.87	EUR	2.62	completed	\N	2025-11-28 09:19:51+00
2204	370	27	7869.80	TRY	125.92	completed	\N	2025-11-28 13:24:30+00
2205	436	16	993.83	USD	19.88	completed	\N	2025-11-28 14:52:38+00
2206	550	43	25.02	EUR	0.55	completed	\N	2025-11-28 14:58:52+00
2207	388	24	217.32	USD	2.17	completed	\N	2025-11-28 22:52:06+00
2208	62	18	246.39	USD	4.93	completed	\N	2025-11-29 01:17:24+00
2209	192	9	62.97	EUR	1.13	completed	\N	2025-11-29 02:52:14+00
2210	511	8	25.48	EUR	0.46	completed	\N	2025-11-29 05:07:53+00
2211	364	1	70.89	EUR	0.85	completed	\N	2025-11-29 05:17:17+00
2212	320	36	172.08	USD	1.38	completed	\N	2025-11-29 12:43:51+00
2213	440	21	44.50	EUR	0.45	completed	\N	2025-11-29 14:15:47+00
2214	453	42	443.16	TRY	9.75	completed	\N	2025-11-29 14:18:01+00
2215	436	33	26.65	USD	0.53	completed	\N	2025-11-29 21:18:37+00
2216	191	51	311.02	USD	7.78	completed	\N	2025-11-30 01:00:37+00
2217	565	46	4481.69	TRY	53.78	completed	\N	2025-11-30 01:05:00+00
2218	524	47	99.71	EUR	1.20	completed	\N	2025-11-30 04:10:21+00
2219	406	35	76.09	GBP	1.52	completed	\N	2025-11-30 07:08:22+00
2220	511	3	69.23	EUR	0.83	completed	\N	2025-11-30 10:42:33+00
2221	562	21	70.15	USD	0.00	failed	insufficient_funds	2025-11-30 10:56:20+00
2222	490	46	46.97	USD	0.56	completed	\N	2025-11-30 12:06:51+00
2223	158	22	57.18	USD	0.57	completed	\N	2025-11-30 23:31:28+00
2224	454	2	30.23	GBP	0.36	completed	\N	2025-12-01 00:57:45+00
2225	282	13	564.48	USD	8.47	completed	\N	2025-12-01 02:45:21+00
2226	329	14	248.16	EUR	3.72	completed	\N	2025-12-01 07:18:32+00
2227	85	41	1590.45	TRY	34.99	completed	\N	2025-12-01 09:02:29+00
2228	30	37	183.66	USD	1.47	completed	\N	2025-12-01 17:14:02+00
2229	510	7	25.65	USD	0.46	completed	\N	2025-12-01 17:19:54+00
2230	461	6	28.87	USD	0.52	completed	\N	2025-12-02 00:36:41+00
2231	202	49	49.16	EUR	0.59	completed	\N	2025-12-02 03:04:15+00
2232	317	37	210.74	USD	1.69	completed	\N	2025-12-02 03:39:10+00
2233	196	2	13.11	GBP	0.16	completed	\N	2025-12-02 04:16:24+00
2234	248	9	8.55	USD	0.15	completed	\N	2025-12-02 18:50:07+00
2235	349	3	1434.90	TRY	17.22	completed	\N	2025-12-02 20:40:54+00
2236	72	2	42.50	EUR	0.51	completed	\N	2025-12-02 21:19:16+00
2237	116	27	394.21	USD	0.00	failed	insufficient_funds	2025-12-03 01:18:49+00
2238	67	21	87.65	GBP	0.88	completed	\N	2025-12-03 03:44:40+00
2239	493	9	37.36	EUR	0.67	completed	\N	2025-12-03 04:45:46+00
2240	187	47	53.42	USD	0.64	completed	\N	2025-12-03 07:29:06+00
2241	82	16	862.23	EUR	17.24	completed	\N	2025-12-03 12:13:57+00
2242	181	7	68.32	GBP	1.23	completed	\N	2025-12-03 13:12:12+00
2243	464	3	28.19	USD	0.34	completed	\N	2025-12-03 16:13:25+00
2244	387	27	115.49	GBP	1.85	completed	\N	2025-12-03 16:31:32+00
2245	493	56	21.30	EUR	0.32	completed	\N	2025-12-03 16:43:23+00
2246	517	49	124.12	USD	1.49	completed	\N	2025-12-03 18:01:05+00
2247	421	2	38.16	USD	0.46	completed	\N	2025-12-03 18:56:54+00
2248	580	60	13.31	GBP	0.20	completed	\N	2025-12-03 20:52:30+00
2249	64	44	435.40	TRY	9.58	completed	\N	2025-12-03 23:48:47+00
2250	379	57	75.63	USD	1.13	completed	\N	2025-12-04 02:00:12+00
2251	319	36	228.29	EUR	1.83	completed	\N	2025-12-04 05:22:04+00
2252	116	46	191.98	USD	2.30	completed	\N	2025-12-04 08:03:17+00
2253	162	38	106.92	USD	0.86	completed	\N	2025-12-04 08:54:31+00
2254	286	6	25.59	USD	0.46	completed	\N	2025-12-04 11:03:00+00
2255	88	6	17.69	EUR	0.32	completed	\N	2025-12-04 11:56:54+00
2256	498	9	20.60	USD	0.37	completed	\N	2025-12-05 01:40:30+00
2257	482	51	28.90	GBP	0.72	completed	\N	2025-12-05 01:42:56+00
2258	576	17	17912.21	TRY	358.24	completed	\N	2025-12-05 02:44:47+00
2259	106	57	6.90	USD	0.10	completed	\N	2025-12-05 08:49:08+00
2260	195	8	40.09	EUR	0.72	completed	\N	2025-12-05 10:51:31+00
2261	551	36	92.99	USD	0.74	completed	\N	2025-12-05 10:54:25+00
2262	420	23	68.70	EUR	0.69	completed	\N	2025-12-05 14:18:37+00
2263	375	23	110.17	USD	1.10	completed	\N	2025-12-05 16:54:44+00
2264	564	45	22.94	EUR	0.50	completed	\N	2025-12-05 18:24:04+00
2265	324	36	165.60	USD	1.32	completed	\N	2025-12-05 19:56:18+00
2266	438	20	304.13	EUR	6.08	completed	\N	2025-12-05 20:15:18+00
2267	482	6	26.08	GBP	0.47	completed	\N	2025-12-05 20:45:43+00
2268	76	1	1188.75	TRY	14.27	completed	\N	2025-12-05 22:56:48+00
2269	419	57	12.39	EUR	0.00	refunded	\N	2025-12-05 23:21:16+00
2270	162	38	261.54	USD	2.09	completed	\N	2025-12-05 23:29:38+00
2271	453	12	43907.84	TRY	658.62	completed	\N	2025-12-06 02:50:29+00
2272	436	1	25.36	USD	0.30	completed	\N	2025-12-06 03:40:48+00
2273	73	2	2945.85	TRY	35.35	completed	\N	2025-12-06 16:57:09+00
2274	261	40	61.95	GBP	0.50	completed	\N	2025-12-06 17:08:12+00
2275	283	1	35.47	USD	0.43	completed	\N	2025-12-06 18:36:28+00
2276	73	4	1081.19	TRY	12.97	completed	\N	2025-12-06 18:50:58+00
2277	409	3	45.55	EUR	0.55	completed	\N	2025-12-06 20:12:13+00
2278	334	32	52.28	USD	1.05	completed	\N	2025-12-06 20:44:16+00
2279	323	56	17.30	EUR	0.26	completed	\N	2025-12-06 20:46:57+00
2280	467	36	7428.11	TRY	59.42	completed	\N	2025-12-06 20:48:49+00
2281	537	41	12.04	EUR	0.26	completed	\N	2025-12-06 21:09:17+00
2282	192	17	883.80	EUR	17.68	completed	\N	2025-12-06 22:38:54+00
2283	321	18	310.95	EUR	6.22	completed	\N	2025-12-06 23:07:46+00
2284	65	32	286.03	USD	5.72	completed	\N	2025-12-06 23:48:01+00
2285	531	1	45.99	GBP	0.55	completed	\N	2025-12-07 04:41:36+00
2286	191	1	87.87	USD	1.05	completed	\N	2025-12-07 04:56:16+00
2287	412	25	93.74	GBP	0.94	completed	\N	2025-12-07 06:51:47+00
2288	411	36	23.40	EUR	0.19	completed	\N	2025-12-07 11:03:11+00
2289	570	26	9132.79	TRY	146.12	completed	\N	2025-12-07 12:52:01+00
2290	418	21	131.29	USD	1.31	completed	\N	2025-12-07 21:04:31+00
2291	241	56	1579.84	TRY	23.70	completed	\N	2025-12-08 00:36:21+00
2292	32	21	51.46	GBP	0.51	completed	\N	2025-12-08 02:43:31+00
2293	440	21	54.00	EUR	0.54	completed	\N	2025-12-08 10:12:23+00
2294	96	21	59.61	USD	0.60	completed	\N	2025-12-08 17:34:02+00
2295	570	6	1309.28	TRY	23.57	completed	\N	2025-12-08 17:54:11+00
2296	30	4	88.98	USD	1.07	completed	\N	2025-12-08 19:41:28+00
2297	161	38	144.40	EUR	1.16	completed	\N	2025-12-09 02:34:51+00
2298	503	3	15.39	USD	0.18	completed	\N	2025-12-09 12:30:09+00
2299	191	46	372.88	USD	4.47	completed	\N	2025-12-09 14:24:37+00
2300	311	47	24.42	USD	0.29	completed	\N	2025-12-09 18:38:15+00
2301	560	31	68.82	USD	1.38	completed	\N	2025-12-09 20:32:23+00
2302	174	8	56.70	USD	1.02	completed	\N	2025-12-09 21:00:47+00
2303	459	31	5092.20	TRY	101.84	completed	\N	2025-12-10 02:45:32+00
2304	514	7	1166.99	TRY	21.01	completed	\N	2025-12-10 04:15:12+00
2305	161	44	19.75	EUR	0.43	completed	\N	2025-12-10 05:12:22+00
2306	454	2	38.17	GBP	0.46	completed	\N	2025-12-10 05:48:27+00
2307	346	2	558.71	TRY	6.70	completed	\N	2025-12-10 05:51:22+00
2308	559	23	2879.49	TRY	28.79	completed	\N	2025-12-10 06:04:51+00
2309	145	24	28.13	EUR	0.28	completed	\N	2025-12-10 09:41:00+00
2310	498	21	54.70	USD	0.55	completed	\N	2025-12-10 09:57:58+00
2311	564	41	11.88	EUR	0.26	completed	\N	2025-12-10 11:44:14+00
2312	319	36	218.64	EUR	1.75	completed	\N	2025-12-10 14:12:32+00
2313	36	6	23.42	USD	0.42	completed	\N	2025-12-10 15:30:53+00
2314	198	20	533.94	EUR	10.68	completed	\N	2025-12-10 15:35:49+00
2315	561	56	14.75	EUR	0.22	completed	\N	2025-12-10 16:58:27+00
2316	215	38	115.85	GBP	0.00	failed	insufficient_funds	2025-12-10 19:27:40+00
2317	455	11	612.30	EUR	9.18	completed	\N	2025-12-10 20:25:46+00
2318	514	57	524.36	TRY	7.87	completed	\N	2025-12-10 23:35:19+00
2319	474	4	64.09	USD	0.77	completed	\N	2025-12-11 03:53:32+00
2320	294	26	847.21	USD	13.56	completed	\N	2025-12-11 05:25:43+00
2321	555	46	79.41	USD	0.95	completed	\N	2025-12-11 07:52:14+00
2322	320	52	568.24	USD	14.21	completed	\N	2025-12-11 08:06:19+00
2323	560	24	61.73	USD	0.62	completed	\N	2025-12-11 14:50:44+00
2324	460	21	1623.64	TRY	16.24	completed	\N	2025-12-11 16:44:07+00
2325	554	6	1360.10	TRY	24.48	completed	\N	2025-12-11 19:01:07+00
2326	174	41	6.34	USD	0.14	completed	\N	2025-12-11 22:10:15+00
2327	549	44	14.85	GBP	0.33	completed	\N	2025-12-12 03:03:47+00
2328	194	36	54.76	USD	0.00	failed	limit_exceeded	2025-12-12 03:43:33+00
2329	190	59	666.48	TRY	10.00	completed	\N	2025-12-12 03:58:32+00
2330	335	29	228.71	EUR	3.66	completed	\N	2025-12-12 06:21:00+00
2331	379	23	79.88	USD	0.80	completed	\N	2025-12-12 09:55:32+00
2332	166	31	4365.47	TRY	87.31	completed	\N	2025-12-12 15:14:45+00
2333	42	1	2910.28	TRY	34.92	completed	\N	2025-12-12 18:56:59+00
2334	506	6	59.77	USD	1.08	completed	\N	2025-12-12 20:57:11+00
2335	534	16	7794.36	TRY	155.89	completed	\N	2025-12-12 22:54:02+00
2336	280	33	19.64	EUR	0.39	completed	\N	2025-12-13 04:37:07+00
2337	558	48	168.45	GBP	2.02	completed	\N	2025-12-13 08:18:10+00
2338	193	41	707.66	TRY	15.57	completed	\N	2025-12-13 10:34:24+00
2339	67	5	33.40	GBP	0.40	completed	\N	2025-12-13 13:26:12+00
2340	490	46	90.90	USD	1.09	completed	\N	2025-12-13 16:10:35+00
2341	82	39	135.18	EUR	1.08	completed	\N	2025-12-13 20:49:12+00
2342	49	29	647.47	USD	10.36	completed	\N	2025-12-13 21:37:56+00
2343	544	8	17.99	EUR	0.00	refunded	\N	2025-12-14 02:12:15+00
2344	395	8	54.98	GBP	0.99	completed	\N	2025-12-14 03:38:12+00
2345	571	6	113.04	EUR	2.03	completed	\N	2025-12-14 05:22:13+00
2346	264	27	375.59	USD	6.01	completed	\N	2025-12-14 08:07:08+00
2347	379	18	347.26	USD	6.95	completed	\N	2025-12-14 09:14:32+00
2348	22	60	19.24	EUR	0.29	completed	\N	2025-12-14 09:59:04+00
2349	138	33	2858.70	TRY	57.17	completed	\N	2025-12-14 12:35:34+00
2350	563	56	89.82	USD	0.00	failed	insufficient_funds	2025-12-14 12:47:14+00
2351	335	6	87.70	EUR	1.58	completed	\N	2025-12-14 15:58:29+00
2352	523	50	296.15	EUR	3.55	completed	\N	2025-12-14 16:48:04+00
2353	9	13	265.24	EUR	3.98	completed	\N	2025-12-14 18:56:50+00
2354	295	57	8.62	EUR	0.13	completed	\N	2025-12-14 19:25:38+00
2355	186	13	33525.66	TRY	502.88	completed	\N	2025-12-14 20:46:06+00
2356	170	56	23.63	USD	0.35	completed	\N	2025-12-14 21:48:40+00
2357	320	18	100.20	USD	2.00	completed	\N	2025-12-14 22:28:03+00
2358	375	53	172.79	USD	4.32	completed	\N	2025-12-14 23:05:01+00
2359	26	6	20.27	USD	0.36	completed	\N	2025-12-14 23:26:21+00
2360	560	18	321.05	USD	6.42	completed	\N	2025-12-15 05:09:05+00
2361	16	4	66.12	USD	0.79	completed	\N	2025-12-15 08:53:04+00
2362	187	6	38.91	USD	0.70	completed	\N	2025-12-15 08:59:54+00
2363	499	47	106.51	EUR	1.28	completed	\N	2025-12-15 14:31:57+00
2364	173	9	24.27	EUR	0.44	completed	\N	2025-12-15 17:35:24+00
2365	533	57	11.11	GBP	0.00	refunded	\N	2025-12-15 21:39:58+00
2366	49	55	41.46	USD	1.04	completed	\N	2025-12-15 22:52:02+00
2367	250	47	9815.94	TRY	117.79	completed	\N	2025-12-16 01:02:14+00
2368	57	59	25.42	GBP	0.38	completed	\N	2025-12-16 01:06:17+00
2369	58	34	67.28	GBP	1.35	completed	\N	2025-12-16 07:36:38+00
2370	477	9	38.77	USD	0.70	completed	\N	2025-12-16 07:54:57+00
2371	319	24	72.51	EUR	0.73	completed	\N	2025-12-16 09:28:22+00
2372	99	6	1600.03	TRY	28.80	completed	\N	2025-12-16 11:13:34+00
2373	326	4	3867.01	TRY	46.40	completed	\N	2025-12-16 11:46:15+00
2374	49	51	17.47	USD	0.44	completed	\N	2025-12-16 20:12:23+00
2375	514	3	1541.49	TRY	18.50	completed	\N	2025-12-16 20:47:40+00
2376	145	56	35.97	EUR	0.54	completed	\N	2025-12-17 00:15:23+00
2377	492	1	1236.35	TRY	0.00	failed	insufficient_funds	2025-12-17 03:37:51+00
2378	554	41	530.56	TRY	11.67	completed	\N	2025-12-17 05:06:11+00
2379	195	6	11.29	EUR	0.20	completed	\N	2025-12-17 05:52:45+00
2380	515	11	409.31	USD	6.14	completed	\N	2025-12-17 07:44:10+00
2381	460	1	1162.02	TRY	13.94	completed	\N	2025-12-17 10:54:18+00
2382	178	4	25.61	EUR	0.31	completed	\N	2025-12-17 13:33:40+00
2383	18	17	14934.99	TRY	298.70	completed	\N	2025-12-17 16:54:08+00
2384	523	29	145.19	EUR	2.32	completed	\N	2025-12-17 18:59:47+00
2385	408	56	16.16	USD	0.24	completed	\N	2025-12-17 22:08:49+00
2386	33	2	22.61	EUR	0.27	completed	\N	2025-12-17 23:00:59+00
2387	151	16	618.31	USD	0.00	failed	card_declined	2025-12-17 23:43:04+00
2388	131	57	8.69	EUR	0.13	completed	\N	2025-12-18 03:31:06+00
2389	414	11	209.45	EUR	3.14	completed	\N	2025-12-18 04:42:13+00
2390	86	1	106.44	GBP	1.28	completed	\N	2025-12-18 04:46:13+00
2391	520	16	327.76	USD	6.56	completed	\N	2025-12-18 05:35:01+00
2392	140	58	12.75	EUR	0.19	completed	\N	2025-12-18 05:40:22+00
2393	471	9	25.53	EUR	0.46	completed	\N	2025-12-18 08:06:00+00
2394	57	34	81.05	GBP	1.62	completed	\N	2025-12-18 10:17:31+00
2395	191	12	450.97	USD	6.76	completed	\N	2025-12-18 12:32:35+00
2396	51	51	48.42	EUR	0.00	refunded	\N	2025-12-18 15:35:14+00
2397	361	53	72.54	GBP	1.81	completed	\N	2025-12-18 17:07:59+00
2398	463	35	64.45	GBP	1.29	completed	\N	2025-12-18 18:13:53+00
2399	319	13	1312.12	EUR	19.68	completed	\N	2025-12-18 22:12:36+00
2400	81	7	50.90	USD	0.92	completed	\N	2025-12-18 22:52:34+00
2401	193	1	437.66	TRY	5.25	completed	\N	2025-12-18 23:14:07+00
2402	506	36	80.60	USD	0.64	completed	\N	2025-12-19 03:50:49+00
2403	85	9	772.16	TRY	13.90	completed	\N	2025-12-19 04:37:46+00
2404	581	2	27.84	USD	0.33	completed	\N	2025-12-19 14:15:42+00
2405	79	51	152.00	EUR	3.80	completed	\N	2025-12-19 15:01:15+00
2406	96	57	14.86	USD	0.22	completed	\N	2025-12-19 15:57:02+00
2407	314	1	76.16	USD	0.91	completed	\N	2025-12-19 17:13:39+00
2408	44	1	2151.62	TRY	25.82	completed	\N	2025-12-19 20:10:54+00
2409	96	2	9.23	USD	0.11	completed	\N	2025-12-19 21:05:56+00
2410	559	45	382.52	TRY	8.42	completed	\N	2025-12-19 23:11:08+00
2411	137	49	99.86	EUR	1.20	completed	\N	2025-12-20 02:44:15+00
2412	163	30	21084.96	TRY	337.36	completed	\N	2025-12-20 04:45:08+00
2413	388	11	607.18	USD	9.11	completed	\N	2025-12-20 06:01:28+00
2414	163	26	36437.91	TRY	583.01	completed	\N	2025-12-20 07:57:40+00
2415	361	13	133.71	GBP	0.00	refunded	\N	2025-12-20 11:14:02+00
2416	115	46	5389.53	TRY	64.67	completed	\N	2025-12-20 11:41:03+00
2417	285	26	414.10	GBP	6.63	completed	\N	2025-12-20 16:47:35+00
2418	438	3	30.26	EUR	0.36	completed	\N	2025-12-20 19:01:45+00
2419	424	7	48.68	EUR	0.88	completed	\N	2025-12-20 23:19:26+00
2420	376	1	56.92	GBP	0.68	completed	\N	2025-12-21 00:30:55+00
2421	420	13	408.30	EUR	6.12	completed	\N	2025-12-21 03:58:31+00
2422	222	6	660.15	TRY	11.88	completed	\N	2025-12-21 04:28:47+00
2423	379	11	649.73	USD	9.75	completed	\N	2025-12-21 05:16:56+00
2424	438	1	24.18	EUR	0.29	completed	\N	2025-12-21 06:29:27+00
2425	271	2	9.44	GBP	0.11	completed	\N	2025-12-21 14:39:26+00
2426	205	36	68.68	USD	0.55	completed	\N	2025-12-21 15:04:07+00
2427	323	16	192.54	EUR	3.85	completed	\N	2025-12-21 18:57:00+00
2428	175	6	33.26	USD	0.60	completed	\N	2025-12-21 19:54:54+00
2429	419	56	14.87	EUR	0.22	completed	\N	2025-12-21 21:43:17+00
2430	514	1	907.06	TRY	10.88	completed	\N	2025-12-21 23:10:12+00
2431	96	21	33.40	USD	0.33	completed	\N	2025-12-21 23:25:18+00
2432	169	2	20.30	GBP	0.24	completed	\N	2025-12-22 00:08:44+00
2433	365	1	78.36	EUR	0.94	completed	\N	2025-12-22 01:17:25+00
2434	560	21	57.10	USD	0.00	failed	limit_exceeded	2025-12-22 02:05:50+00
2435	514	1	1323.52	TRY	15.88	completed	\N	2025-12-22 04:29:58+00
2436	543	21	45.26	USD	0.45	completed	\N	2025-12-22 04:58:55+00
2437	206	56	10.15	USD	0.15	completed	\N	2025-12-22 05:53:41+00
2438	492	21	2476.01	TRY	24.76	completed	\N	2025-12-22 07:01:02+00
2439	14	26	233.78	EUR	3.74	completed	\N	2025-12-22 07:09:24+00
2440	334	58	10.30	USD	0.15	completed	\N	2025-12-22 09:25:17+00
2441	181	6	9.87	GBP	0.18	completed	\N	2025-12-22 15:36:21+00
2442	8	17	11358.94	TRY	227.18	completed	\N	2025-12-22 15:58:21+00
2443	418	16	159.61	USD	3.19	completed	\N	2025-12-23 03:31:54+00
2444	117	36	90.75	EUR	0.73	completed	\N	2025-12-23 03:58:38+00
2445	421	57	11.34	USD	0.17	completed	\N	2025-12-23 04:25:02+00
2446	461	45	9.44	USD	0.21	completed	\N	2025-12-23 04:50:50+00
2447	47	58	17.78	USD	0.27	completed	\N	2025-12-23 05:41:46+00
2448	317	13	1251.01	USD	0.00	failed	fraud_suspected	2025-12-23 06:41:30+00
2449	117	1	28.00	EUR	0.34	completed	\N	2025-12-23 07:59:19+00
2450	306	47	84.53	GBP	1.01	completed	\N	2025-12-23 09:55:45+00
2451	543	33	158.31	USD	3.17	completed	\N	2025-12-23 10:27:23+00
2452	508	11	38071.47	TRY	571.07	completed	\N	2025-12-23 13:21:58+00
2453	294	1	45.74	USD	0.55	completed	\N	2025-12-23 14:11:40+00
2454	409	6	14.62	EUR	0.26	completed	\N	2025-12-23 18:56:05+00
2455	3	40	139.28	EUR	1.11	completed	\N	2025-12-23 19:35:34+00
2456	403	27	73.50	USD	1.18	completed	\N	2025-12-23 19:36:13+00
2457	76	41	523.96	TRY	11.53	completed	\N	2025-12-23 19:53:55+00
2458	162	21	98.90	USD	0.00	failed	limit_exceeded	2025-12-23 20:49:20+00
2459	13	54	69.15	USD	0.00	refunded	\N	2025-12-24 04:11:12+00
2460	107	57	10.30	USD	0.00	refunded	\N	2025-12-24 05:35:38+00
2461	137	47	230.36	EUR	2.76	completed	\N	2025-12-24 06:25:29+00
2462	527	11	399.97	USD	6.00	completed	\N	2025-12-24 10:08:12+00
2463	361	56	15.48	GBP	0.23	completed	\N	2025-12-24 13:26:44+00
2464	316	1	49.91	EUR	0.60	completed	\N	2025-12-24 14:57:38+00
2465	99	35	1972.24	TRY	39.44	completed	\N	2025-12-24 16:16:20+00
2466	232	32	49.61	USD	0.99	completed	\N	2025-12-24 17:26:54+00
2467	524	53	74.14	EUR	1.85	completed	\N	2025-12-24 18:30:57+00
2468	481	1	55.88	USD	0.67	completed	\N	2025-12-24 18:58:48+00
2469	545	1	65.16	USD	0.78	completed	\N	2025-12-24 19:10:49+00
2470	15	27	746.40	USD	0.00	failed	card_declined	2025-12-24 20:58:58+00
2471	459	11	9618.01	TRY	0.00	failed	insufficient_funds	2025-12-25 03:26:12+00
2472	15	51	24.54	USD	0.61	completed	\N	2025-12-25 05:34:46+00
2473	246	9	53.91	EUR	0.97	completed	\N	2025-12-25 08:46:23+00
2474	174	1	62.49	USD	0.75	completed	\N	2025-12-25 11:22:39+00
2475	116	44	10.68	USD	0.23	completed	\N	2025-12-25 12:19:14+00
2476	412	26	989.65	GBP	15.83	completed	\N	2025-12-25 12:20:28+00
2477	154	2	48.27	USD	0.58	completed	\N	2025-12-25 12:57:03+00
2478	565	43	432.62	TRY	9.52	completed	\N	2025-12-25 18:14:39+00
2479	72	47	326.59	EUR	0.00	refunded	\N	2025-12-26 05:05:21+00
2480	392	6	10.86	USD	0.20	completed	\N	2025-12-26 11:03:43+00
2481	436	22	72.11	USD	0.72	completed	\N	2025-12-26 11:45:45+00
2482	376	10	34.56	GBP	0.62	completed	\N	2025-12-26 15:40:52+00
2483	306	4	17.32	GBP	0.21	completed	\N	2025-12-26 17:15:07+00
2484	13	57	33.46	USD	0.50	completed	\N	2025-12-26 22:45:09+00
2485	151	57	26.56	USD	0.40	completed	\N	2025-12-27 05:46:37+00
2486	172	58	17.95	USD	0.27	completed	\N	2025-12-27 06:00:21+00
2487	524	42	7.81	EUR	0.17	completed	\N	2025-12-27 12:10:49+00
2488	178	21	90.71	EUR	0.91	completed	\N	2025-12-27 17:16:48+00
2489	186	3	749.05	TRY	8.99	completed	\N	2025-12-27 22:00:42+00
2490	289	2	28.92	GBP	0.35	completed	\N	2025-12-27 22:57:41+00
2491	346	42	628.13	TRY	13.82	completed	\N	2025-12-28 00:15:21+00
2492	198	6	47.83	EUR	0.86	completed	\N	2025-12-28 05:14:14+00
2493	193	31	4502.99	TRY	90.06	completed	\N	2025-12-28 08:45:53+00
2494	358	58	25.15	USD	0.38	completed	\N	2025-12-28 09:56:47+00
2495	453	49	10847.65	TRY	130.17	completed	\N	2025-12-28 10:50:37+00
2496	78	6	13.73	EUR	0.25	completed	\N	2025-12-28 11:11:34+00
2497	170	1	35.96	USD	0.43	completed	\N	2025-12-28 12:09:47+00
2498	280	2	26.42	EUR	0.32	completed	\N	2025-12-28 18:05:00+00
2499	549	7	17.65	GBP	0.32	completed	\N	2025-12-28 18:27:06+00
2500	314	56	23.56	USD	0.35	completed	\N	2025-12-28 20:06:28+00
2501	504	56	25.63	EUR	0.38	completed	\N	2025-12-29 01:39:27+00
2502	208	26	233.72	USD	3.74	completed	\N	2025-12-29 05:38:43+00
2503	560	17	288.68	USD	5.77	completed	\N	2025-12-29 12:25:47+00
2504	534	1	815.97	TRY	9.79	completed	\N	2025-12-29 21:56:01+00
2505	445	35	45.21	USD	0.90	completed	\N	2025-12-29 23:20:42+00
2506	289	57	21.03	GBP	0.32	completed	\N	2025-12-29 23:22:41+00
2507	369	1	2050.17	TRY	24.60	completed	\N	2025-12-30 03:52:40+00
2508	65	51	89.73	USD	2.24	completed	\N	2025-12-30 08:23:31+00
2509	4	22	61.69	USD	0.62	completed	\N	2025-12-30 08:44:13+00
2510	543	56	18.16	USD	0.00	failed	insufficient_funds	2025-12-30 16:13:46+00
2511	258	4	39.52	USD	0.47	completed	\N	2025-12-30 17:45:17+00
2512	493	2	34.22	EUR	0.41	completed	\N	2025-12-30 18:21:58+00
2513	507	37	2206.13	TRY	17.65	completed	\N	2025-12-31 00:18:18+00
2514	321	56	33.12	EUR	0.50	completed	\N	2025-12-31 02:15:06+00
2515	193	26	7202.60	TRY	0.00	failed	card_declined	2025-12-31 05:12:13+00
2516	140	8	13.42	EUR	0.24	completed	\N	2025-12-31 05:18:29+00
2517	196	48	63.39	GBP	0.76	completed	\N	2025-12-31 06:54:37+00
2518	524	59	13.12	EUR	0.20	completed	\N	2025-12-31 14:54:33+00
2519	140	16	40.32	EUR	0.81	completed	\N	2025-12-31 18:45:45+00
2520	319	7	54.33	EUR	0.98	completed	\N	2025-12-31 22:01:35+00
2521	344	16	247.44	EUR	4.95	completed	\N	2026-01-01 08:12:11+00
2522	167	9	33.70	USD	0.61	completed	\N	2026-01-01 09:18:14+00
2523	267	40	112.98	USD	0.90	completed	\N	2026-01-01 09:31:12+00
2524	38	50	24.80	GBP	0.30	completed	\N	2026-01-01 12:31:19+00
2525	13	11	695.76	USD	10.44	completed	\N	2026-01-01 12:42:38+00
2526	410	3	30.40	GBP	0.36	completed	\N	2026-01-01 12:44:45+00
2527	463	7	45.80	GBP	0.82	completed	\N	2026-01-01 14:16:30+00
2528	126	60	21.68	EUR	0.33	completed	\N	2026-01-01 20:17:00+00
2529	515	24	60.57	USD	0.61	completed	\N	2026-01-01 20:33:01+00
2530	346	35	5114.67	TRY	102.29	completed	\N	2026-01-01 22:01:37+00
2531	551	23	122.04	USD	1.22	completed	\N	2026-01-01 22:48:59+00
2532	209	27	4991.72	TRY	79.87	completed	\N	2026-01-02 11:55:54+00
2533	74	34	94.89	EUR	1.90	completed	\N	2026-01-02 21:15:53+00
2534	583	58	8.79	USD	0.00	failed	card_declined	2026-01-02 21:59:44+00
2535	413	56	29.22	USD	0.44	completed	\N	2026-01-03 00:56:45+00
2536	202	36	95.52	EUR	0.76	completed	\N	2026-01-03 04:07:39+00
2537	263	15	888.74	EUR	13.33	completed	\N	2026-01-03 07:23:12+00
2538	463	4	57.85	GBP	0.69	completed	\N	2026-01-03 08:46:20+00
2539	1	48	9629.41	TRY	115.55	completed	\N	2026-01-03 16:05:34+00
2540	14	1	44.59	EUR	0.54	completed	\N	2026-01-03 17:47:54+00
2541	26	54	60.03	USD	1.50	completed	\N	2026-01-03 18:35:27+00
2542	42	4	1483.73	TRY	17.80	completed	\N	2026-01-03 20:59:22+00
2543	181	4	78.48	GBP	0.94	completed	\N	2026-01-03 21:08:51+00
2544	585	1	15.73	GBP	0.19	completed	\N	2026-01-04 00:01:44+00
2545	5	2	515.65	TRY	6.19	completed	\N	2026-01-04 00:17:02+00
2546	120	53	39.17	EUR	0.98	completed	\N	2026-01-04 02:07:06+00
2547	235	59	19.56	USD	0.29	completed	\N	2026-01-04 05:24:04+00
2548	72	23	44.63	EUR	0.45	completed	\N	2026-01-04 08:26:50+00
2549	321	36	128.67	EUR	0.00	failed	card_declined	2026-01-04 08:35:09+00
2550	336	3	1720.10	TRY	20.64	completed	\N	2026-01-04 11:16:39+00
2551	17	1	36.65	EUR	0.44	completed	\N	2026-01-05 06:39:15+00
2552	163	8	1101.95	TRY	19.84	completed	\N	2026-01-05 08:09:09+00
2553	233	1	2023.23	TRY	24.28	completed	\N	2026-01-05 18:25:13+00
2554	3	31	25.77	EUR	0.00	refunded	\N	2026-01-05 20:37:18+00
2555	137	36	242.73	EUR	1.94	completed	\N	2026-01-06 00:12:46+00
2556	185	16	3506.18	TRY	70.12	completed	\N	2026-01-06 10:48:35+00
2557	333	7	20.10	EUR	0.36	completed	\N	2026-01-06 10:55:55+00
2558	170	9	22.23	USD	0.40	completed	\N	2026-01-06 13:11:43+00
2559	493	44	19.66	EUR	0.43	completed	\N	2026-01-06 15:00:33+00
2560	348	19	544.42	USD	10.89	completed	\N	2026-01-06 18:23:32+00
2561	300	32	31.52	USD	0.63	completed	\N	2026-01-06 19:08:15+00
2562	220	44	22.74	USD	0.00	refunded	\N	2026-01-07 00:11:06+00
2563	374	26	28321.64	TRY	453.15	completed	\N	2026-01-07 00:46:49+00
2564	4	26	979.17	USD	15.67	completed	\N	2026-01-07 00:56:17+00
2565	549	7	27.55	GBP	0.50	completed	\N	2026-01-07 03:41:10+00
2566	188	13	319.96	EUR	4.80	completed	\N	2026-01-07 06:02:29+00
2567	370	58	548.91	TRY	8.23	completed	\N	2026-01-08 01:00:23+00
2568	536	32	102.71	USD	2.05	completed	\N	2026-01-08 11:23:03+00
2569	80	42	13.04	USD	0.29	completed	\N	2026-01-08 16:23:26+00
2570	414	32	91.51	EUR	1.83	completed	\N	2026-01-08 19:16:35+00
2571	320	23	70.88	USD	0.71	completed	\N	2026-01-08 20:12:19+00
2572	374	38	4528.25	TRY	36.23	completed	\N	2026-01-08 20:42:14+00
2573	406	32	19.19	GBP	0.38	completed	\N	2026-01-08 22:40:26+00
2574	57	3	48.16	GBP	0.58	completed	\N	2026-01-08 22:54:47+00
2575	120	16	559.95	EUR	11.20	completed	\N	2026-01-08 23:12:59+00
2576	207	29	10888.98	TRY	174.22	completed	\N	2026-01-09 02:49:55+00
2577	247	4	26.89	GBP	0.32	completed	\N	2026-01-09 04:24:24+00
2578	554	3	1839.31	TRY	22.07	completed	\N	2026-01-09 05:31:18+00
2579	583	56	35.86	USD	0.54	completed	\N	2026-01-09 13:22:31+00
2580	302	34	135.00	EUR	2.70	completed	\N	2026-01-09 13:41:54+00
2581	543	13	161.32	USD	2.42	completed	\N	2026-01-09 17:37:07+00
2582	85	21	2466.38	TRY	24.66	completed	\N	2026-01-09 22:08:35+00
2583	96	23	58.07	USD	0.58	completed	\N	2026-01-10 13:03:53+00
2584	72	29	689.20	EUR	11.03	completed	\N	2026-01-10 14:19:29+00
2585	506	36	102.14	USD	0.82	completed	\N	2026-01-10 18:11:52+00
2586	370	1	2400.88	TRY	0.00	failed	fraud_suspected	2026-01-10 22:51:27+00
2587	126	56	21.42	EUR	0.32	completed	\N	2026-01-11 01:02:22+00
2588	191	9	106.60	USD	0.00	failed	fraud_suspected	2026-01-11 01:46:48+00
2589	120	7	37.91	EUR	0.68	completed	\N	2026-01-11 03:24:11+00
2590	537	2	116.37	EUR	1.40	completed	\N	2026-01-11 08:34:45+00
2591	327	6	875.26	TRY	15.75	completed	\N	2026-01-11 10:11:54+00
2592	303	6	1075.01	TRY	19.35	completed	\N	2026-01-11 19:06:30+00
2593	213	21	2308.80	TRY	23.09	completed	\N	2026-01-11 20:33:05+00
2594	206	9	35.29	USD	0.64	completed	\N	2026-01-11 21:22:36+00
2595	140	52	26.75	EUR	0.67	completed	\N	2026-01-12 00:20:10+00
2596	55	37	139.30	EUR	1.11	completed	\N	2026-01-12 01:42:31+00
2597	440	26	215.51	EUR	3.45	completed	\N	2026-01-12 02:36:07+00
2598	96	1	19.73	USD	0.24	completed	\N	2026-01-12 04:30:10+00
2599	232	6	37.25	USD	0.67	completed	\N	2026-01-12 16:47:32+00
2600	326	33	3634.45	TRY	72.69	completed	\N	2026-01-12 18:38:57+00
2601	316	31	98.43	EUR	1.97	completed	\N	2026-01-13 03:57:54+00
2602	10	47	3123.55	TRY	37.48	completed	\N	2026-01-13 06:13:24+00
2603	563	36	101.75	USD	0.81	completed	\N	2026-01-13 09:19:32+00
2604	546	26	1462.35	USD	23.40	completed	\N	2026-01-13 11:29:48+00
2605	437	31	71.81	EUR	1.44	completed	\N	2026-01-13 12:03:56+00
2606	533	13	957.03	GBP	0.00	failed	insufficient_funds	2026-01-13 15:17:09+00
2607	298	39	150.04	USD	1.20	completed	\N	2026-01-13 15:28:49+00
2608	320	23	54.84	USD	0.55	completed	\N	2026-01-13 18:29:35+00
2609	79	31	84.74	EUR	1.69	completed	\N	2026-01-13 18:55:22+00
2610	524	12	636.09	EUR	9.54	completed	\N	2026-01-14 06:59:18+00
2611	516	7	33.11	USD	0.60	completed	\N	2026-01-14 19:26:05+00
2612	10	50	16862.47	TRY	202.35	completed	\N	2026-01-14 20:13:31+00
2613	514	7	937.83	TRY	16.88	completed	\N	2026-01-14 21:02:09+00
2614	79	6	39.69	EUR	0.71	completed	\N	2026-01-15 01:02:43+00
2615	15	31	46.13	USD	0.92	completed	\N	2026-01-15 05:48:50+00
2616	457	49	109.51	GBP	1.31	completed	\N	2026-01-15 13:59:02+00
2617	222	57	606.93	TRY	9.10	completed	\N	2026-01-15 18:19:24+00
2618	207	52	7935.05	TRY	198.38	completed	\N	2026-01-15 18:22:20+00
2619	289	3	44.70	GBP	0.54	completed	\N	2026-01-15 22:56:05+00
2620	459	46	7618.64	TRY	0.00	failed	card_declined	2026-01-15 23:32:46+00
2621	61	58	824.87	TRY	12.37	completed	\N	2026-01-16 09:44:59+00
2622	154	49	208.71	USD	2.50	completed	\N	2026-01-16 10:17:04+00
2623	216	27	454.28	GBP	7.27	completed	\N	2026-01-16 11:13:30+00
2624	510	22	44.16	USD	0.44	completed	\N	2026-01-16 15:06:31+00
2625	493	28	697.21	EUR	11.16	completed	\N	2026-01-16 20:13:22+00
2626	132	11	518.38	USD	7.78	completed	\N	2026-01-16 22:14:32+00
2627	99	16	6732.55	TRY	134.65	completed	\N	2026-01-17 01:41:09+00
2628	348	43	15.60	USD	0.34	completed	\N	2026-01-17 05:40:44+00
2629	166	1	1880.72	TRY	22.57	completed	\N	2026-01-17 07:00:12+00
2630	324	19	479.37	USD	9.59	completed	\N	2026-01-17 20:53:00+00
2631	227	2	15.95	USD	0.19	completed	\N	2026-01-17 21:08:43+00
2632	556	33	61.64	EUR	1.23	completed	\N	2026-01-17 21:16:31+00
2633	364	5	101.45	EUR	1.22	completed	\N	2026-01-17 22:59:38+00
2634	374	51	4874.02	TRY	121.85	completed	\N	2026-01-18 02:45:07+00
2635	106	38	134.74	USD	1.08	completed	\N	2026-01-18 06:27:36+00
2636	191	4	163.23	USD	1.96	completed	\N	2026-01-18 09:57:36+00
2637	196	56	37.42	GBP	0.56	completed	\N	2026-01-18 10:42:13+00
2638	191	26	633.53	USD	10.14	completed	\N	2026-01-18 21:11:52+00
2639	408	23	54.55	USD	0.55	completed	\N	2026-01-19 03:23:20+00
2640	158	57	14.71	USD	0.22	completed	\N	2026-01-19 05:18:27+00
2641	162	11	409.70	USD	6.15	completed	\N	2026-01-19 09:21:27+00
2642	6	40	105.37	USD	0.84	completed	\N	2026-01-19 10:33:45+00
2643	350	6	43.67	USD	0.79	completed	\N	2026-01-19 12:47:54+00
2644	9	29	87.93	EUR	1.41	completed	\N	2026-01-19 15:00:10+00
2645	292	22	71.69	USD	0.72	completed	\N	2026-01-19 15:22:40+00
2646	550	9	22.52	EUR	0.41	completed	\N	2026-01-19 15:55:28+00
2647	295	52	68.80	EUR	1.72	completed	\N	2026-01-19 19:41:05+00
2648	379	7	103.48	USD	1.86	completed	\N	2026-01-20 01:06:36+00
2649	472	1	53.93	EUR	0.65	completed	\N	2026-01-20 04:07:56+00
2650	127	43	12.63	USD	0.28	completed	\N	2026-01-20 04:22:23+00
2651	310	9	37.65	EUR	0.68	completed	\N	2026-01-20 06:06:30+00
2652	537	1	47.69	EUR	0.57	completed	\N	2026-01-20 08:54:05+00
2653	191	37	132.82	USD	1.06	completed	\N	2026-01-20 09:04:50+00
2654	217	11	4517.46	EUR	0.00	failed	fraud_suspected	2026-01-20 09:52:23+00
2655	412	57	39.62	GBP	0.59	completed	\N	2026-01-20 13:40:54+00
2656	492	22	1519.91	TRY	15.20	completed	\N	2026-01-20 13:46:35+00
2657	26	17	404.84	USD	8.10	completed	\N	2026-01-20 13:57:45+00
2658	115	50	10522.01	TRY	126.26	completed	\N	2026-01-21 01:16:51+00
2659	33	34	55.22	EUR	0.00	refunded	\N	2026-01-21 02:06:43+00
2660	177	11	47422.66	TRY	711.34	completed	\N	2026-01-21 03:56:00+00
2661	191	51	81.00	USD	2.03	completed	\N	2026-01-21 04:28:14+00
2662	235	1	36.53	USD	0.44	completed	\N	2026-01-21 05:56:46+00
2663	506	25	83.18	USD	0.83	completed	\N	2026-01-21 10:04:01+00
2664	178	4	24.90	EUR	0.30	completed	\N	2026-01-21 21:37:08+00
2665	317	6	19.51	USD	0.35	completed	\N	2026-01-21 21:45:23+00
2666	560	10	70.16	USD	1.26	completed	\N	2026-01-21 23:10:58+00
2667	474	26	190.25	USD	3.04	completed	\N	2026-01-22 02:41:43+00
2668	559	3	1685.72	TRY	20.23	completed	\N	2026-01-22 02:51:02+00
2669	515	6	91.54	USD	1.65	completed	\N	2026-01-22 07:04:53+00
2670	439	28	1014.63	USD	16.23	completed	\N	2026-01-22 07:23:14+00
2671	191	36	147.65	USD	1.18	completed	\N	2026-01-22 07:52:54+00
2672	223	7	24.43	USD	0.44	completed	\N	2026-01-22 08:26:25+00
2673	89	9	1547.40	TRY	27.85	completed	\N	2026-01-22 16:55:53+00
2674	204	3	33.68	EUR	0.40	completed	\N	2026-01-22 21:23:31+00
2675	71	6	28.77	USD	0.52	completed	\N	2026-01-22 23:28:24+00
2676	181	31	65.60	GBP	1.31	completed	\N	2026-01-22 23:51:17+00
2677	273	3	1296.86	TRY	15.56	completed	\N	2026-01-23 03:30:50+00
2678	126	6	28.49	EUR	0.51	completed	\N	2026-01-23 04:21:40+00
2679	83	59	23.63	EUR	0.35	completed	\N	2026-01-23 04:38:46+00
2680	490	7	52.10	USD	0.94	completed	\N	2026-01-23 07:32:21+00
2681	81	9	46.82	USD	0.84	completed	\N	2026-01-23 11:12:36+00
2682	523	14	558.48	EUR	0.00	failed	card_declined	2026-01-23 14:46:21+00
2683	566	6	48.41	USD	0.87	completed	\N	2026-01-23 23:48:08+00
2684	59	56	632.67	TRY	9.49	completed	\N	2026-01-24 02:59:46+00
2685	253	8	1037.86	TRY	18.68	completed	\N	2026-01-24 05:52:03+00
2686	255	1	71.09	USD	0.85	completed	\N	2026-01-24 06:38:01+00
2687	536	26	169.74	USD	2.72	completed	\N	2026-01-24 07:49:16+00
2688	192	53	188.40	EUR	4.71	completed	\N	2026-01-24 20:14:14+00
2689	449	10	843.16	TRY	15.18	completed	\N	2026-01-24 23:43:04+00
2690	348	46	119.85	USD	1.44	completed	\N	2026-01-25 01:06:55+00
2691	324	37	68.87	USD	0.55	completed	\N	2026-01-25 01:34:41+00
2692	559	1	1096.75	TRY	13.16	completed	\N	2026-01-25 06:17:14+00
2693	420	46	154.99	EUR	1.86	completed	\N	2026-01-25 12:32:56+00
2694	187	6	30.98	USD	0.56	completed	\N	2026-01-25 13:24:18+00
2695	494	46	126.47	USD	1.52	completed	\N	2026-01-25 14:59:53+00
2696	72	1	41.96	EUR	0.50	completed	\N	2026-01-25 22:57:49+00
2697	210	44	26.48	USD	0.58	completed	\N	2026-01-25 23:13:47+00
2698	81	12	977.14	USD	14.66	completed	\N	2026-01-26 03:24:48+00
2699	316	2	16.66	EUR	0.20	completed	\N	2026-01-26 05:30:16+00
2700	73	34	4094.47	TRY	81.89	completed	\N	2026-01-26 09:28:55+00
2701	65	38	73.75	USD	0.59	completed	\N	2026-01-26 09:53:55+00
2702	66	53	25.94	EUR	0.65	completed	\N	2026-01-26 10:32:59+00
2703	576	36	7862.96	TRY	62.90	completed	\N	2026-01-26 16:02:19+00
2704	335	57	10.87	EUR	0.16	completed	\N	2026-01-26 21:27:29+00
2705	454	31	82.77	GBP	1.66	completed	\N	2026-01-26 23:17:20+00
2706	9	6	33.54	EUR	0.60	completed	\N	2026-01-27 09:45:15+00
2707	85	8	831.62	TRY	14.97	completed	\N	2026-01-27 14:53:49+00
2708	140	58	10.27	EUR	0.15	completed	\N	2026-01-27 16:19:28+00
2709	158	16	147.84	USD	2.96	completed	\N	2026-01-28 03:25:38+00
2710	523	38	205.11	EUR	1.64	completed	\N	2026-01-28 03:33:54+00
2711	514	11	4645.40	TRY	69.68	completed	\N	2026-01-28 04:07:30+00
2712	175	7	13.29	USD	0.24	completed	\N	2026-01-28 09:47:43+00
2713	570	51	7095.53	TRY	177.39	completed	\N	2026-01-28 13:15:24+00
2714	10	40	5829.77	TRY	46.64	completed	\N	2026-01-28 20:59:50+00
2715	410	10	19.78	GBP	0.36	completed	\N	2026-01-28 21:01:21+00
2716	169	21	21.66	GBP	0.22	completed	\N	2026-01-28 23:09:47+00
2717	507	33	4546.41	TRY	90.93	completed	\N	2026-01-29 08:14:35+00
2718	185	38	2938.05	TRY	23.50	completed	\N	2026-01-29 16:20:32+00
2719	8	32	7103.48	TRY	142.07	completed	\N	2026-01-29 17:27:08+00
2720	411	31	61.33	EUR	1.23	completed	\N	2026-01-30 00:12:05+00
2721	224	26	26351.16	TRY	421.62	completed	\N	2026-01-30 01:24:31+00
2722	208	28	1416.45	USD	22.66	completed	\N	2026-01-30 01:44:47+00
2723	261	56	10.20	GBP	0.15	completed	\N	2026-01-30 02:55:11+00
2724	206	7	28.82	USD	0.52	completed	\N	2026-01-30 03:52:20+00
2725	472	26	555.46	EUR	8.89	completed	\N	2026-01-30 06:08:20+00
2726	24	45	581.89	TRY	12.80	completed	\N	2026-01-30 15:56:23+00
2727	96	6	27.71	USD	0.50	completed	\N	2026-01-30 18:38:53+00
2728	33	31	113.34	EUR	0.00	refunded	\N	2026-01-31 09:07:59+00
2729	200	6	43.99	USD	0.79	completed	\N	2026-01-31 10:16:32+00
2730	205	15	175.80	USD	2.64	completed	\N	2026-01-31 11:46:32+00
2731	499	46	261.94	EUR	3.14	completed	\N	2026-01-31 12:05:01+00
2732	179	48	10552.09	TRY	126.63	completed	\N	2026-01-31 18:48:23+00
2733	475	11	7964.84	TRY	119.47	completed	\N	2026-02-01 02:40:32+00
2734	190	39	4628.21	TRY	37.03	completed	\N	2026-02-01 07:34:50+00
2735	196	57	14.03	GBP	0.21	completed	\N	2026-02-01 08:10:56+00
2736	22	7	52.47	EUR	0.94	completed	\N	2026-02-01 09:40:51+00
2737	450	1	1895.90	TRY	22.75	completed	\N	2026-02-01 09:55:48+00
2738	450	15	17728.28	TRY	265.92	completed	\N	2026-02-01 16:26:39+00
2739	293	7	24.78	EUR	0.45	completed	\N	2026-02-02 01:07:54+00
2740	14	26	528.12	EUR	8.45	completed	\N	2026-02-02 04:02:13+00
2741	375	36	174.76	USD	1.40	completed	\N	2026-02-02 04:19:43+00
2742	81	37	202.96	USD	1.62	completed	\N	2026-02-02 06:52:35+00
2743	120	38	110.51	EUR	0.88	completed	\N	2026-02-02 07:26:22+00
2744	261	26	298.95	GBP	4.78	completed	\N	2026-02-02 09:32:31+00
2745	174	38	162.48	USD	1.30	completed	\N	2026-02-02 10:34:41+00
2746	99	6	968.18	TRY	17.43	completed	\N	2026-02-02 15:27:33+00
2747	409	6	25.96	EUR	0.47	completed	\N	2026-02-02 16:07:07+00
2748	51	51	157.49	EUR	3.94	completed	\N	2026-02-02 17:20:06+00
2749	449	16	4429.86	TRY	88.60	completed	\N	2026-02-02 21:41:27+00
2750	138	8	1263.91	TRY	22.75	completed	\N	2026-02-03 03:48:29+00
2751	508	1	1523.54	TRY	18.28	completed	\N	2026-02-03 04:18:30+00
2752	69	7	867.40	TRY	15.61	completed	\N	2026-02-03 06:56:59+00
2753	461	32	61.12	USD	1.22	completed	\N	2026-02-03 10:59:38+00
2754	16	42	7.57	USD	0.17	completed	\N	2026-02-03 14:24:06+00
2755	444	2	2169.75	TRY	26.04	completed	\N	2026-02-03 16:54:57+00
2756	38	6	68.65	GBP	1.24	completed	\N	2026-02-03 20:28:18+00
2757	406	3	19.07	GBP	0.23	completed	\N	2026-02-03 23:13:11+00
2758	137	6	72.75	EUR	1.31	completed	\N	2026-02-04 00:06:19+00
2759	419	57	26.08	EUR	0.39	completed	\N	2026-02-04 01:22:15+00
2760	493	16	198.13	EUR	3.96	completed	\N	2026-02-04 01:27:29+00
2761	181	9	45.85	GBP	0.83	completed	\N	2026-02-04 03:00:00+00
2762	263	22	44.68	EUR	0.45	completed	\N	2026-02-04 03:26:19+00
2763	516	17	312.83	USD	6.26	completed	\N	2026-02-04 06:36:40+00
2764	327	32	1090.71	TRY	21.81	completed	\N	2026-02-04 12:35:21+00
2765	392	33	114.42	USD	2.29	completed	\N	2026-02-04 15:23:44+00
2766	307	1	98.57	USD	1.18	completed	\N	2026-02-04 17:12:32+00
2767	181	21	72.59	GBP	0.73	completed	\N	2026-02-04 21:54:28+00
2768	537	1	25.92	EUR	0.31	completed	\N	2026-02-04 23:31:42+00
2769	174	41	21.76	USD	0.48	completed	\N	2026-02-04 23:53:00+00
2770	375	52	101.29	USD	2.53	completed	\N	2026-02-05 03:43:37+00
2771	10	7	3537.16	TRY	63.67	completed	\N	2026-02-05 11:26:41+00
2772	61	14	30327.38	TRY	454.91	completed	\N	2026-02-05 12:55:53+00
2773	478	1	11.26	EUR	0.14	completed	\N	2026-02-05 13:35:16+00
2774	66	1	80.31	EUR	0.96	completed	\N	2026-02-05 17:47:50+00
2775	556	2	42.05	EUR	0.50	completed	\N	2026-02-06 03:49:58+00
2776	174	53	119.03	USD	2.98	completed	\N	2026-02-06 04:17:58+00
2777	169	32	42.45	GBP	0.85	completed	\N	2026-02-06 05:49:24+00
2778	420	37	63.38	EUR	0.51	completed	\N	2026-02-06 06:09:56+00
2779	457	48	119.86	GBP	1.44	completed	\N	2026-02-06 07:37:07+00
2780	237	24	48.51	EUR	0.49	completed	\N	2026-02-06 09:34:10+00
2781	382	2	19.34	GBP	0.00	refunded	\N	2026-02-06 10:55:33+00
2782	377	47	282.02	USD	3.38	completed	\N	2026-02-06 13:07:13+00
2783	192	16	163.35	EUR	3.27	completed	\N	2026-02-06 16:54:18+00
2784	311	8	21.85	USD	0.39	completed	\N	2026-02-06 18:15:51+00
2785	351	21	2242.59	TRY	22.43	completed	\N	2026-02-06 19:41:54+00
2786	230	58	17.60	EUR	0.26	completed	\N	2026-02-06 20:00:15+00
2787	533	10	78.64	GBP	1.42	completed	\N	2026-02-06 23:28:18+00
2788	506	57	28.04	USD	0.42	completed	\N	2026-02-07 04:53:58+00
2789	4	7	19.26	USD	0.35	completed	\N	2026-02-07 10:48:17+00
2790	295	4	16.10	EUR	0.19	completed	\N	2026-02-07 10:59:31+00
2791	186	1	3218.68	TRY	38.62	completed	\N	2026-02-07 19:53:14+00
2792	96	11	161.70	USD	2.43	completed	\N	2026-02-07 23:50:19+00
2793	411	13	570.22	EUR	8.55	completed	\N	2026-02-08 00:31:20+00
2794	455	37	364.10	EUR	2.91	completed	\N	2026-02-08 04:14:18+00
2795	382	60	7.99	GBP	0.12	completed	\N	2026-02-08 05:09:11+00
2796	76	53	1979.65	TRY	49.49	completed	\N	2026-02-08 11:31:52+00
2797	174	57	11.65	USD	0.00	refunded	\N	2026-02-08 20:12:14+00
2798	236	37	144.72	EUR	1.16	completed	\N	2026-02-08 20:40:49+00
2799	136	56	6.36	GBP	0.10	completed	\N	2026-02-09 02:27:04+00
2800	537	4	37.58	EUR	0.00	failed	insufficient_funds	2026-02-09 10:09:44+00
2801	119	47	122.28	EUR	1.47	completed	\N	2026-02-09 10:15:19+00
2802	142	19	232.87	USD	4.66	completed	\N	2026-02-09 16:17:46+00
2803	552	35	89.85	USD	0.00	refunded	\N	2026-02-09 23:37:13+00
2804	526	16	16317.02	TRY	326.34	completed	\N	2026-02-10 02:19:25+00
2805	409	2	63.44	EUR	0.76	completed	\N	2026-02-10 03:43:53+00
2806	71	6	40.07	USD	0.72	completed	\N	2026-02-10 06:01:17+00
2807	328	19	148.55	EUR	2.97	completed	\N	2026-02-10 06:09:33+00
2808	82	26	643.17	EUR	10.29	completed	\N	2026-02-10 12:03:48+00
2809	107	1	17.66	USD	0.21	completed	\N	2026-02-10 13:20:11+00
2810	543	19	679.90	USD	13.60	completed	\N	2026-02-10 18:01:14+00
2811	190	5	1575.68	TRY	0.00	failed	insufficient_funds	2026-02-10 22:18:44+00
2812	539	10	23.53	EUR	0.42	completed	\N	2026-02-11 00:04:32+00
2813	82	9	57.15	EUR	1.03	completed	\N	2026-02-11 06:24:19+00
2814	114	10	40.84	EUR	0.74	completed	\N	2026-02-11 08:22:01+00
2815	36	50	187.34	USD	2.25	completed	\N	2026-02-11 10:12:57+00
2816	397	9	93.35	USD	1.68	completed	\N	2026-02-11 10:46:40+00
2817	534	36	6317.29	TRY	50.54	completed	\N	2026-02-11 17:28:11+00
2818	378	11	141.82	GBP	2.13	completed	\N	2026-02-11 18:13:52+00
2819	191	51	304.76	USD	7.62	completed	\N	2026-02-11 20:32:02+00
2820	148	46	25.07	GBP	0.30	completed	\N	2026-02-11 22:22:51+00
2821	106	47	144.52	USD	1.73	completed	\N	2026-02-12 02:32:11+00
2822	13	52	96.28	USD	2.41	completed	\N	2026-02-12 09:57:29+00
2823	383	57	9.85	USD	0.15	completed	\N	2026-02-12 16:43:25+00
2824	53	23	142.77	USD	1.43	completed	\N	2026-02-12 18:38:07+00
2825	319	47	105.51	EUR	1.27	completed	\N	2026-02-13 00:06:50+00
2826	57	32	51.66	GBP	0.00	failed	insufficient_funds	2026-02-13 04:28:45+00
2827	392	7	48.93	USD	0.88	completed	\N	2026-02-13 04:36:53+00
2828	225	44	8.23	EUR	0.18	completed	\N	2026-02-13 08:22:29+00
2829	388	8	102.04	USD	1.84	completed	\N	2026-02-13 13:06:15+00
2830	345	7	80.79	USD	1.45	completed	\N	2026-02-13 16:16:43+00
2831	373	31	83.01	USD	1.66	completed	\N	2026-02-13 20:29:22+00
2832	95	42	10.30	EUR	0.23	completed	\N	2026-02-13 23:15:35+00
2833	560	26	435.57	USD	6.97	completed	\N	2026-02-14 00:40:41+00
2834	6	1	85.11	USD	1.02	completed	\N	2026-02-14 00:50:29+00
2835	225	5	32.47	EUR	0.39	completed	\N	2026-02-14 02:27:25+00
2836	263	57	24.52	EUR	0.37	completed	\N	2026-02-14 04:04:30+00
2837	81	29	68.61	USD	1.10	completed	\N	2026-02-14 04:47:14+00
2838	65	11	706.80	USD	10.60	completed	\N	2026-02-14 09:47:02+00
2839	372	3	744.69	TRY	8.94	completed	\N	2026-02-14 11:54:16+00
2840	49	15	1868.93	USD	0.00	failed	limit_exceeded	2026-02-14 15:42:37+00
2841	181	26	97.64	GBP	0.00	refunded	\N	2026-02-14 16:22:58+00
2842	569	12	249.55	EUR	3.74	completed	\N	2026-02-14 16:55:33+00
2843	128	36	4190.99	TRY	33.53	completed	\N	2026-02-14 17:48:17+00
2844	379	55	175.04	USD	4.38	completed	\N	2026-02-14 17:52:19+00
2845	559	6	1150.53	TRY	20.71	completed	\N	2026-02-15 03:19:24+00
2846	8	36	3901.30	TRY	31.21	completed	\N	2026-02-15 03:55:47+00
2847	181	3	36.72	GBP	0.44	completed	\N	2026-02-15 07:01:51+00
2848	355	14	55914.97	TRY	838.72	completed	\N	2026-02-15 13:38:44+00
2849	186	21	1109.16	TRY	11.09	completed	\N	2026-02-15 20:49:27+00
2850	417	23	49.17	GBP	0.49	completed	\N	2026-02-16 00:46:00+00
2851	361	8	41.92	GBP	0.75	completed	\N	2026-02-16 05:39:23+00
2852	478	3	29.02	EUR	0.35	completed	\N	2026-02-16 05:51:06+00
2853	454	27	358.56	GBP	5.74	completed	\N	2026-02-16 06:06:37+00
2854	418	34	68.62	USD	1.37	completed	\N	2026-02-16 11:01:06+00
2855	337	35	52.86	USD	1.06	completed	\N	2026-02-16 14:37:23+00
2856	546	42	22.61	USD	0.50	completed	\N	2026-02-16 17:32:13+00
2857	191	54	168.75	USD	4.22	completed	\N	2026-02-16 19:29:58+00
2858	221	58	640.28	TRY	9.60	completed	\N	2026-02-16 23:18:45+00
2859	376	41	9.46	GBP	0.21	completed	\N	2026-02-17 06:21:10+00
2860	36	8	19.52	USD	0.35	completed	\N	2026-02-17 07:52:06+00
2861	515	38	50.90	USD	0.41	completed	\N	2026-02-17 08:45:48+00
2862	308	42	22.55	USD	0.00	failed	insufficient_funds	2026-02-17 08:46:07+00
2863	493	26	423.24	EUR	6.77	completed	\N	2026-02-17 08:46:13+00
2864	129	16	320.94	USD	6.42	completed	\N	2026-02-17 22:50:49+00
2865	475	6	584.91	TRY	10.53	completed	\N	2026-02-18 00:21:21+00
2866	115	4	1214.72	TRY	14.58	completed	\N	2026-02-18 01:46:35+00
2867	205	19	208.39	USD	4.17	completed	\N	2026-02-18 02:41:19+00
2868	194	1	42.04	USD	0.50	completed	\N	2026-02-18 02:55:52+00
2869	536	24	31.79	USD	0.32	completed	\N	2026-02-18 11:58:58+00
2870	437	31	55.07	EUR	1.10	completed	\N	2026-02-18 13:04:38+00
2871	493	34	131.81	EUR	2.64	completed	\N	2026-02-18 19:36:14+00
2872	178	36	92.83	EUR	0.74	completed	\N	2026-02-18 22:12:15+00
2873	499	1	24.49	EUR	0.00	failed	insufficient_funds	2026-02-19 07:14:42+00
2874	376	58	15.22	GBP	0.00	failed	insufficient_funds	2026-02-19 13:38:23+00
2875	76	56	242.12	TRY	3.63	completed	\N	2026-02-19 16:19:51+00
2876	375	9	73.61	USD	1.32	completed	\N	2026-02-20 02:09:57+00
2877	255	56	26.64	USD	0.40	completed	\N	2026-02-20 05:33:07+00
2878	550	38	306.00	EUR	2.45	completed	\N	2026-02-20 05:42:38+00
2879	345	27	494.78	USD	7.92	completed	\N	2026-02-20 07:12:39+00
2880	526	8	867.86	TRY	15.62	completed	\N	2026-02-20 08:03:09+00
2881	567	17	19512.99	TRY	390.26	completed	\N	2026-02-20 08:31:24+00
2882	192	12	311.13	EUR	4.67	completed	\N	2026-02-20 22:33:39+00
2883	478	53	81.78	EUR	0.00	failed	card_declined	2026-02-21 05:08:29+00
2884	489	6	7.62	GBP	0.14	completed	\N	2026-02-21 16:22:09+00
2885	153	37	58.75	GBP	0.47	completed	\N	2026-02-21 18:27:55+00
2886	15	7	44.24	USD	0.80	completed	\N	2026-02-21 20:57:51+00
2887	305	7	1172.86	TRY	21.11	completed	\N	2026-02-21 21:53:34+00
2888	249	41	13.74	USD	0.30	completed	\N	2026-02-22 08:51:04+00
2889	492	3	1882.83	TRY	22.59	completed	\N	2026-02-22 09:08:25+00
2890	531	19	381.78	GBP	0.00	refunded	\N	2026-02-22 09:45:34+00
2891	14	6	37.43	EUR	0.67	completed	\N	2026-02-22 12:09:38+00
2892	319	7	42.27	EUR	0.76	completed	\N	2026-02-22 13:12:51+00
2893	494	25	50.75	USD	0.51	completed	\N	2026-02-22 13:50:13+00
2894	142	46	127.08	USD	1.52	completed	\N	2026-02-22 15:06:47+00
2895	455	12	402.65	EUR	6.04	completed	\N	2026-02-22 19:36:44+00
2896	417	25	90.16	GBP	0.90	completed	\N	2026-02-23 12:45:30+00
2897	105	44	12.21	EUR	0.27	completed	\N	2026-02-23 16:23:08+00
2898	517	8	56.23	USD	1.01	completed	\N	2026-02-23 17:46:52+00
2899	417	12	538.29	GBP	8.07	completed	\N	2026-02-24 00:06:16+00
2900	543	41	9.52	USD	0.21	completed	\N	2026-02-24 05:05:39+00
2901	38	3	82.08	GBP	0.98	completed	\N	2026-02-24 10:35:56+00
2902	51	36	100.87	EUR	0.81	completed	\N	2026-02-24 19:23:59+00
2903	454	44	5.94	GBP	0.13	completed	\N	2026-02-24 21:48:16+00
2904	444	57	517.04	TRY	7.76	completed	\N	2026-02-25 00:37:35+00
2905	40	17	250.34	USD	5.01	completed	\N	2026-02-25 06:36:10+00
2906	178	9	16.57	EUR	0.30	completed	\N	2026-02-25 09:07:39+00
2907	56	57	19.48	USD	0.29	completed	\N	2026-02-25 10:34:16+00
2908	86	8	33.51	GBP	0.60	completed	\N	2026-02-25 10:59:05+00
2909	93	3	2125.11	TRY	25.50	completed	\N	2026-02-25 14:28:36+00
2910	449	59	524.05	TRY	7.86	completed	\N	2026-02-25 16:02:25+00
2911	3	56	4.71	EUR	0.00	refunded	\N	2026-02-25 17:15:48+00
2912	526	34	5609.30	TRY	0.00	refunded	\N	2026-02-25 19:41:43+00
2913	7	8	1266.83	TRY	22.80	completed	\N	2026-02-25 23:14:04+00
2914	192	21	115.47	EUR	1.15	completed	\N	2026-02-26 03:50:24+00
2915	317	29	754.16	USD	12.07	completed	\N	2026-02-26 04:43:00+00
2916	506	37	56.26	USD	0.45	completed	\N	2026-02-26 05:20:53+00
2917	505	39	6524.04	TRY	52.19	completed	\N	2026-02-26 06:38:16+00
2918	100	45	9.23	USD	0.20	completed	\N	2026-02-26 08:11:52+00
2919	73	6	1281.43	TRY	23.07	completed	\N	2026-02-26 09:55:46+00
2920	304	21	54.32	USD	0.54	completed	\N	2026-02-26 10:22:34+00
2921	150	24	1861.14	TRY	18.61	completed	\N	2026-02-26 16:24:59+00
2922	106	21	52.08	USD	0.52	completed	\N	2026-02-26 20:00:11+00
2923	559	8	5268.02	TRY	94.82	completed	\N	2026-02-26 20:50:06+00
2924	374	11	16161.82	TRY	242.43	completed	\N	2026-02-26 21:42:17+00
2925	463	47	39.60	GBP	0.00	failed	card_declined	2026-02-26 22:29:56+00
2926	407	26	261.57	USD	4.19	completed	\N	2026-02-27 02:46:08+00
2927	140	21	39.36	EUR	0.39	completed	\N	2026-02-27 03:07:59+00
2928	194	44	11.62	USD	0.26	completed	\N	2026-02-27 04:40:22+00
2929	576	27	20890.35	TRY	334.25	completed	\N	2026-02-27 04:48:42+00
2930	395	7	40.73	GBP	0.73	completed	\N	2026-02-27 09:52:12+00
2931	96	33	63.53	USD	1.27	completed	\N	2026-02-27 13:45:18+00
2932	181	21	27.72	GBP	0.28	completed	\N	2026-02-27 14:09:13+00
2933	75	1	2270.88	TRY	0.00	refunded	\N	2026-02-27 14:45:15+00
2934	192	23	118.43	EUR	1.18	completed	\N	2026-02-28 11:57:58+00
2935	114	12	840.69	EUR	12.61	completed	\N	2026-02-28 12:31:31+00
2936	40	38	118.06	USD	0.94	completed	\N	2026-02-28 12:31:58+00
2937	174	22	69.00	USD	0.69	completed	\N	2026-02-28 13:01:48+00
2938	530	31	62.31	USD	1.25	completed	\N	2026-02-28 15:27:39+00
2939	126	21	34.69	EUR	0.35	completed	\N	2026-02-28 19:19:38+00
2940	250	41	802.75	TRY	17.66	completed	\N	2026-02-28 19:43:16+00
2941	269	15	752.81	USD	11.29	completed	\N	2026-02-28 21:33:11+00
2942	22	39	64.91	EUR	0.52	completed	\N	2026-03-01 03:23:47+00
2943	38	31	54.24	GBP	1.08	completed	\N	2026-03-01 04:29:18+00
2944	418	24	49.36	USD	0.49	completed	\N	2026-03-01 06:19:58+00
2945	81	6	62.54	USD	1.13	completed	\N	2026-03-01 11:34:52+00
2946	365	57	16.01	EUR	0.24	completed	\N	2026-03-01 12:51:40+00
2947	329	21	63.01	EUR	0.63	completed	\N	2026-03-01 14:31:12+00
2948	206	9	43.24	USD	0.78	completed	\N	2026-03-01 15:07:06+00
2949	271	21	42.88	GBP	0.43	completed	\N	2026-03-01 15:57:17+00
2950	464	6	24.86	USD	0.45	completed	\N	2026-03-01 16:59:22+00
2951	369	56	819.04	TRY	12.29	completed	\N	2026-03-01 22:35:08+00
2952	476	19	127.95	EUR	2.56	completed	\N	2026-03-02 01:30:54+00
2953	338	22	94.07	EUR	0.94	completed	\N	2026-03-02 02:06:15+00
2954	3	51	67.76	EUR	1.69	completed	\N	2026-03-02 03:13:56+00
2955	345	6	59.87	USD	1.08	completed	\N	2026-03-02 11:02:38+00
2956	581	50	101.04	USD	1.21	completed	\N	2026-03-02 15:53:37+00
2957	467	12	11150.05	TRY	167.25	completed	\N	2026-03-02 18:47:34+00
2958	450	11	32577.66	TRY	0.00	failed	fraud_suspected	2026-03-02 19:28:31+00
2959	365	10	46.52	EUR	0.84	completed	\N	2026-03-02 20:08:32+00
2960	109	24	57.16	USD	0.57	completed	\N	2026-03-02 22:57:48+00
2961	545	16	222.47	USD	4.45	completed	\N	2026-03-03 03:50:25+00
2962	8	6	3082.88	TRY	55.49	completed	\N	2026-03-03 20:14:58+00
2963	337	48	200.20	USD	2.40	completed	\N	2026-03-03 22:30:22+00
2964	137	1	22.33	EUR	0.27	completed	\N	2026-03-04 02:29:42+00
2965	457	18	147.30	GBP	2.95	completed	\N	2026-03-04 05:41:02+00
2966	365	7	44.11	EUR	0.79	completed	\N	2026-03-04 09:55:30+00
2967	127	17	179.72	USD	3.59	completed	\N	2026-03-04 11:52:42+00
2968	323	3	50.20	EUR	0.60	completed	\N	2026-03-04 12:04:41+00
2969	507	46	2697.48	TRY	32.37	completed	\N	2026-03-04 12:50:42+00
2970	181	26	596.66	GBP	0.00	failed	insufficient_funds	2026-03-04 22:09:24+00
2971	191	51	141.29	USD	3.53	completed	\N	2026-03-05 05:08:07+00
2972	444	60	440.72	TRY	6.61	completed	\N	2026-03-05 12:05:38+00
2973	381	2	3046.91	TRY	36.56	completed	\N	2026-03-05 14:09:14+00
2974	361	59	43.27	GBP	0.65	completed	\N	2026-03-05 16:27:04+00
2975	391	35	1485.01	TRY	29.70	completed	\N	2026-03-05 17:23:26+00
2976	1	1	1018.93	TRY	12.23	completed	\N	2026-03-06 05:04:47+00
2977	418	6	20.81	USD	0.00	failed	card_declined	2026-03-06 09:29:39+00
2978	338	33	151.87	EUR	3.04	completed	\N	2026-03-06 10:51:05+00
2979	326	31	1743.00	TRY	34.86	completed	\N	2026-03-06 14:16:02+00
2980	44	8	1001.50	TRY	18.03	completed	\N	2026-03-06 15:14:55+00
2981	543	41	11.76	USD	0.26	completed	\N	2026-03-06 15:31:15+00
2982	261	1	62.07	GBP	0.74	completed	\N	2026-03-06 16:02:26+00
2983	158	8	15.78	USD	0.28	completed	\N	2026-03-06 16:06:58+00
2984	213	32	4605.07	TRY	92.10	completed	\N	2026-03-06 17:44:35+00
2985	206	7	18.45	USD	0.33	completed	\N	2026-03-06 18:31:11+00
2986	464	13	1326.77	USD	19.90	completed	\N	2026-03-06 23:52:55+00
2987	502	41	575.10	TRY	12.65	completed	\N	2026-03-07 02:13:16+00
2988	121	42	21.19	EUR	0.47	completed	\N	2026-03-07 02:41:51+00
2989	316	32	115.57	EUR	2.31	completed	\N	2026-03-07 02:56:43+00
2990	141	48	18.88	USD	0.23	completed	\N	2026-03-07 17:01:01+00
2991	468	49	139.92	USD	1.68	completed	\N	2026-03-08 05:26:58+00
2992	141	3	18.98	USD	0.23	completed	\N	2026-03-08 06:40:38+00
2993	379	27	1915.01	USD	30.64	completed	\N	2026-03-08 08:37:05+00
2994	6	16	206.53	USD	4.13	completed	\N	2026-03-08 14:14:44+00
2995	322	1	75.38	EUR	0.00	failed	insufficient_funds	2026-03-08 22:30:33+00
2996	543	33	137.93	USD	2.76	completed	\N	2026-03-08 23:29:01+00
2997	1	23	2219.60	TRY	22.20	completed	\N	2026-03-09 13:43:40+00
2998	381	39	6890.20	TRY	55.12	completed	\N	2026-03-09 18:41:11+00
2999	40	30	577.78	USD	9.24	completed	\N	2026-03-09 21:19:15+00
3000	321	56	48.57	EUR	0.73	completed	\N	2026-03-10 02:20:50+00
3001	533	11	644.18	GBP	9.66	completed	\N	2026-03-10 09:30:27+00
3002	569	27	187.66	EUR	3.00	completed	\N	2026-03-10 10:35:26+00
3003	369	3	977.77	TRY	11.73	completed	\N	2026-03-10 12:41:39+00
3004	323	33	98.40	EUR	1.97	completed	\N	2026-03-10 13:11:08+00
3005	267	41	9.24	USD	0.20	completed	\N	2026-03-10 15:27:07+00
3006	181	6	14.17	GBP	0.26	completed	\N	2026-03-10 21:19:54+00
3007	417	31	50.06	GBP	1.00	completed	\N	2026-03-11 06:10:15+00
3008	381	8	2801.36	TRY	50.42	completed	\N	2026-03-11 06:26:50+00
3009	493	21	40.14	EUR	0.00	failed	card_declined	2026-03-11 07:51:47+00
3010	360	7	22.52	EUR	0.41	completed	\N	2026-03-11 11:00:31+00
3011	264	6	25.71	USD	0.46	completed	\N	2026-03-11 11:18:36+00
3012	77	7	38.92	EUR	0.70	completed	\N	2026-03-11 12:24:31+00
3013	157	2	27.28	EUR	0.33	completed	\N	2026-03-11 22:56:22+00
3014	552	12	667.56	USD	10.01	completed	\N	2026-03-12 01:05:40+00
3015	316	6	33.78	EUR	0.61	completed	\N	2026-03-12 02:08:23+00
3016	280	56	11.69	EUR	0.18	completed	\N	2026-03-12 06:21:41+00
3017	191	51	70.32	USD	1.76	completed	\N	2026-03-12 09:54:18+00
3018	567	10	1180.22	TRY	21.24	completed	\N	2026-03-12 11:38:13+00
3019	227	57	19.85	USD	0.30	completed	\N	2026-03-12 13:36:35+00
3020	323	56	8.34	EUR	0.13	completed	\N	2026-03-12 22:44:10+00
3021	163	32	3337.35	TRY	66.75	completed	\N	2026-03-13 05:32:31+00
3022	140	52	24.00	EUR	0.60	completed	\N	2026-03-13 08:35:39+00
3023	478	46	96.73	EUR	1.16	completed	\N	2026-03-13 10:47:30+00
3024	170	23	76.95	USD	0.77	completed	\N	2026-03-13 10:55:16+00
3025	10	8	1330.55	TRY	0.00	refunded	\N	2026-03-13 11:48:15+00
3026	167	31	31.54	USD	0.00	refunded	\N	2026-03-13 18:24:43+00
3027	22	24	41.46	EUR	0.41	completed	\N	2026-03-13 19:36:55+00
3028	576	21	3912.01	TRY	39.12	completed	\N	2026-03-13 23:00:06+00
3029	207	51	7399.29	TRY	184.98	completed	\N	2026-03-14 00:42:14+00
3030	170	5	62.26	USD	0.75	completed	\N	2026-03-14 02:24:52+00
3031	392	3	54.43	USD	0.65	completed	\N	2026-03-14 02:25:40+00
3032	59	1	1312.55	TRY	15.75	completed	\N	2026-03-14 04:51:56+00
3033	137	7	36.46	EUR	0.00	failed	limit_exceeded	2026-03-14 08:07:26+00
3034	190	56	415.45	TRY	6.23	completed	\N	2026-03-14 08:55:13+00
3035	422	31	74.80	USD	1.50	completed	\N	2026-03-14 09:36:40+00
3036	418	2	54.56	USD	0.65	completed	\N	2026-03-14 11:04:26+00
3037	170	31	38.69	USD	0.77	completed	\N	2026-03-14 12:11:08+00
3038	109	26	2635.77	USD	42.17	completed	\N	2026-03-14 14:26:54+00
3039	570	1	1460.35	TRY	17.52	completed	\N	2026-03-14 15:06:10+00
3040	244	1	18.31	USD	0.22	completed	\N	2026-03-14 23:04:23+00
3041	253	2	1027.78	TRY	12.33	completed	\N	2026-03-15 02:59:28+00
3042	257	6	808.53	TRY	14.55	completed	\N	2026-03-15 06:29:40+00
3043	52	6	20.90	EUR	0.38	completed	\N	2026-03-15 09:00:17+00
3044	69	3	704.65	TRY	8.46	completed	\N	2026-03-15 09:39:45+00
3045	76	37	2587.71	TRY	20.70	completed	\N	2026-03-15 09:42:12+00
3046	194	11	914.96	USD	0.00	failed	limit_exceeded	2026-03-15 10:32:12+00
3047	499	21	74.57	EUR	0.75	completed	\N	2026-03-15 11:00:01+00
3048	316	1	30.55	EUR	0.37	completed	\N	2026-03-15 12:30:58+00
3049	406	21	52.91	GBP	0.00	refunded	\N	2026-03-15 13:38:18+00
3050	535	46	58.97	USD	0.71	completed	\N	2026-03-15 22:28:23+00
3051	547	33	34.75	USD	0.70	completed	\N	2026-03-16 00:04:22+00
3052	324	8	58.81	USD	1.06	completed	\N	2026-03-16 02:29:43+00
3053	112	58	20.65	USD	0.31	completed	\N	2026-03-16 13:37:31+00
3054	395	33	80.75	GBP	0.00	failed	fraud_suspected	2026-03-16 18:45:35+00
3055	155	9	44.55	EUR	0.80	completed	\N	2026-03-16 21:26:41+00
3056	560	4	43.38	USD	0.52	completed	\N	2026-03-17 03:10:41+00
3057	332	17	423.37	USD	8.47	completed	\N	2026-03-17 05:22:13+00
3058	308	2	142.98	USD	1.72	completed	\N	2026-03-17 05:47:09+00
3059	171	1	23.35	EUR	0.28	completed	\N	2026-03-17 08:59:51+00
3060	475	1	2183.04	TRY	26.20	completed	\N	2026-03-17 09:54:05+00
3061	152	11	744.11	GBP	11.16	completed	\N	2026-03-17 13:57:02+00
3062	80	32	83.92	USD	1.68	completed	\N	2026-03-17 14:55:47+00
3063	1	4	1596.96	TRY	19.16	completed	\N	2026-03-17 16:04:51+00
3064	302	41	10.35	EUR	0.23	completed	\N	2026-03-17 17:26:59+00
3065	33	56	17.46	EUR	0.26	completed	\N	2026-03-17 21:00:50+00
3066	279	42	20.52	USD	0.45	completed	\N	2026-03-18 06:09:48+00
3067	140	60	11.89	EUR	0.18	completed	\N	2026-03-18 06:33:25+00
3068	112	21	74.94	USD	0.00	failed	insufficient_funds	2026-03-18 10:52:37+00
3069	208	16	292.60	USD	5.85	completed	\N	2026-03-18 10:54:32+00
3070	176	11	11836.48	TRY	0.00	refunded	\N	2026-03-18 11:14:16+00
3071	73	13	49536.00	TRY	0.00	failed	fraud_suspected	2026-03-18 11:41:57+00
3072	562	2	25.48	USD	0.31	completed	\N	2026-03-18 11:45:31+00
3073	200	1	24.62	USD	0.30	completed	\N	2026-03-18 18:56:26+00
3074	217	11	418.17	EUR	6.27	completed	\N	2026-03-18 23:09:08+00
3075	422	3	39.92	USD	0.48	completed	\N	2026-03-19 00:26:01+00
3076	230	2	47.70	EUR	0.57	completed	\N	2026-03-19 02:03:02+00
3077	181	56	17.37	GBP	0.26	completed	\N	2026-03-19 03:26:31+00
3078	351	41	232.88	TRY	5.12	completed	\N	2026-03-19 03:30:36+00
3079	18	7	1551.50	TRY	27.93	completed	\N	2026-03-19 07:00:38+00
3080	127	23	37.79	USD	0.38	completed	\N	2026-03-19 08:19:48+00
3081	388	26	431.27	USD	6.90	completed	\N	2026-03-19 09:00:03+00
3082	321	12	266.91	EUR	4.00	completed	\N	2026-03-19 10:57:02+00
3083	141	43	18.25	USD	0.40	completed	\N	2026-03-19 14:22:50+00
3084	376	1	52.34	GBP	0.63	completed	\N	2026-03-19 14:57:53+00
3085	157	17	106.31	EUR	2.13	completed	\N	2026-03-19 16:54:28+00
3086	448	57	688.62	TRY	0.00	refunded	\N	2026-03-20 00:14:06+00
3087	562	41	11.95	USD	0.26	completed	\N	2026-03-20 04:55:41+00
3088	497	11	307.38	EUR	4.61	completed	\N	2026-03-20 05:17:57+00
3089	280	37	26.70	EUR	0.21	completed	\N	2026-03-20 09:32:43+00
3090	321	53	96.47	EUR	2.41	completed	\N	2026-03-20 12:20:42+00
3091	337	4	101.77	USD	1.22	completed	\N	2026-03-20 13:44:05+00
3092	531	51	378.03	GBP	0.00	failed	fraud_suspected	2026-03-20 16:39:27+00
3093	280	42	9.74	EUR	0.21	completed	\N	2026-03-20 17:14:50+00
3094	523	12	425.96	EUR	6.39	completed	\N	2026-03-20 22:08:11+00
3095	40	21	110.74	USD	1.11	completed	\N	2026-03-20 23:49:45+00
3096	42	26	17384.81	TRY	278.16	completed	\N	2026-03-21 02:39:21+00
3097	327	40	3276.33	TRY	26.21	completed	\N	2026-03-21 03:39:29+00
3098	300	52	12.19	USD	0.00	failed	insufficient_funds	2026-03-21 05:02:19+00
3099	510	3	25.90	USD	0.31	completed	\N	2026-03-21 12:08:45+00
3100	560	16	332.19	USD	0.00	failed	insufficient_funds	2026-03-21 17:01:01+00
3101	176	36	5247.08	TRY	41.98	completed	\N	2026-03-21 23:51:24+00
3102	355	30	63458.36	TRY	1015.33	completed	\N	2026-03-22 00:07:02+00
3103	167	8	25.35	USD	0.46	completed	\N	2026-03-22 01:54:19+00
3104	241	10	1757.19	TRY	31.63	completed	\N	2026-03-22 10:50:57+00
3105	335	56	11.15	EUR	0.17	completed	\N	2026-03-22 13:36:35+00
3106	172	8	45.75	USD	0.82	completed	\N	2026-03-22 13:58:51+00
3107	29	2	37.06	EUR	0.44	completed	\N	2026-03-22 16:52:12+00
3108	223	13	357.69	USD	0.00	refunded	\N	2026-03-22 17:47:53+00
3109	426	6	433.22	TRY	7.80	completed	\N	2026-03-22 19:15:59+00
3110	289	59	27.17	GBP	0.41	completed	\N	2026-03-22 20:01:56+00
3111	304	2	33.68	USD	0.40	completed	\N	2026-03-22 20:10:46+00
3112	93	5	994.14	TRY	11.93	completed	\N	2026-03-22 20:18:49+00
3113	388	16	501.22	USD	10.02	completed	\N	2026-03-22 23:06:15+00
3114	117	31	114.95	EUR	2.30	completed	\N	2026-03-22 23:43:08+00
3115	138	35	1152.48	TRY	0.00	refunded	\N	2026-03-23 06:55:16+00
3116	547	1	59.13	USD	0.71	completed	\N	2026-03-23 08:41:17+00
3117	1	50	2047.18	TRY	24.57	completed	\N	2026-03-23 14:25:22+00
3118	311	6	50.35	USD	0.91	completed	\N	2026-03-23 17:48:44+00
3119	49	51	536.89	USD	13.42	completed	\N	2026-03-23 18:10:26+00
3120	445	42	15.02	USD	0.33	completed	\N	2026-03-23 20:47:46+00
3121	145	56	17.61	EUR	0.26	completed	\N	2026-03-23 21:24:05+00
3122	441	36	129.96	USD	1.04	completed	\N	2026-03-23 22:01:51+00
3123	319	55	152.49	EUR	0.00	failed	card_declined	2026-03-23 22:10:15+00
3124	558	56	9.73	GBP	0.15	completed	\N	2026-03-23 22:17:47+00
3125	392	3	34.79	USD	0.42	completed	\N	2026-03-23 23:42:33+00
3126	185	21	2086.56	TRY	20.87	completed	\N	2026-03-24 01:58:04+00
3127	163	56	553.93	TRY	8.31	completed	\N	2026-03-24 07:54:20+00
3128	536	22	98.05	USD	0.98	completed	\N	2026-03-24 08:02:06+00
3129	468	16	541.98	USD	10.84	completed	\N	2026-03-24 12:19:58+00
3130	285	7	54.19	GBP	0.98	completed	\N	2026-03-24 14:39:11+00
3131	510	2	54.61	USD	0.66	completed	\N	2026-03-24 23:15:53+00
3132	136	56	16.42	GBP	0.25	completed	\N	2026-03-25 00:58:19+00
3133	355	36	7499.83	TRY	60.00	completed	\N	2026-03-25 05:25:55+00
3134	10	42	469.50	TRY	0.00	failed	insufficient_funds	2026-03-25 06:23:44+00
3135	534	41	507.40	TRY	11.16	completed	\N	2026-03-25 06:48:02+00
3136	214	32	96.19	USD	1.92	completed	\N	2026-03-25 07:14:16+00
3137	169	1	41.71	GBP	0.50	completed	\N	2026-03-25 07:30:30+00
3138	510	1	52.05	USD	0.62	completed	\N	2026-03-25 07:41:00+00
3139	172	9	63.99	USD	1.15	completed	\N	2026-03-25 12:49:09+00
3140	492	37	2124.64	TRY	0.00	failed	card_declined	2026-03-25 15:17:30+00
3141	460	23	1174.49	TRY	11.74	completed	\N	2026-03-25 15:55:09+00
3142	164	16	30085.17	TRY	601.70	completed	\N	2026-03-25 15:59:59+00
3143	96	41	19.31	USD	0.42	completed	\N	2026-03-25 22:35:18+00
3144	494	56	22.57	USD	0.34	completed	\N	2026-03-26 14:50:39+00
3145	459	24	1485.25	TRY	0.00	failed	card_declined	2026-03-26 15:08:00+00
3146	560	17	370.30	USD	7.41	completed	\N	2026-03-26 16:12:29+00
3147	420	2	24.34	EUR	0.29	completed	\N	2026-03-26 20:14:33+00
3148	383	28	5604.45	USD	89.67	completed	\N	2026-03-26 20:57:45+00
3149	459	1	4173.21	TRY	50.08	completed	\N	2026-03-26 22:36:48+00
3150	206	19	366.60	USD	7.33	completed	\N	2026-03-26 23:19:32+00
3151	59	5	1177.00	TRY	14.12	completed	\N	2026-03-27 01:11:19+00
3152	116	24	19.46	USD	0.19	completed	\N	2026-03-27 03:20:53+00
3153	195	34	41.60	EUR	0.83	completed	\N	2026-03-27 08:10:24+00
3154	96	6	67.94	USD	1.22	completed	\N	2026-03-27 08:27:46+00
3155	119	8	13.70	EUR	0.25	completed	\N	2026-03-27 10:06:05+00
3156	321	36	101.51	EUR	0.81	completed	\N	2026-03-27 11:26:02+00
3157	191	42	13.45	USD	0.30	completed	\N	2026-03-27 15:38:53+00
3158	33	1	51.85	EUR	0.62	completed	\N	2026-03-27 19:01:28+00
3159	250	22	1657.90	TRY	16.58	completed	\N	2026-03-27 19:23:27+00
3160	45	35	105.42	USD	2.11	completed	\N	2026-03-27 21:00:00+00
3161	439	38	196.07	USD	1.57	completed	\N	2026-03-28 02:05:07+00
3162	319	53	38.70	EUR	0.97	completed	\N	2026-03-28 02:35:31+00
3163	148	2	19.05	GBP	0.23	completed	\N	2026-03-28 08:00:11+00
3164	40	14	1469.77	USD	0.00	failed	limit_exceeded	2026-03-28 08:41:09+00
3165	105	47	210.04	EUR	2.52	completed	\N	2026-03-29 00:06:29+00
3166	350	7	30.01	USD	0.54	completed	\N	2026-03-29 01:39:22+00
3167	516	7	38.15	USD	0.69	completed	\N	2026-03-29 04:56:21+00
3168	429	38	93.73	EUR	0.75	completed	\N	2026-03-29 08:49:16+00
3169	88	21	33.21	EUR	0.33	completed	\N	2026-03-29 09:21:28+00
3170	193	6	1098.53	TRY	19.77	completed	\N	2026-03-29 11:35:06+00
3171	13	26	764.09	USD	12.23	completed	\N	2026-03-29 14:05:51+00
3172	1	28	8508.10	TRY	136.13	completed	\N	2026-03-29 17:39:22+00
3173	396	24	33.22	GBP	0.33	completed	\N	2026-03-29 19:51:27+00
3174	399	57	18.16	EUR	0.27	completed	\N	2026-03-29 21:10:06+00
3175	1	31	2833.47	TRY	56.67	completed	\N	2026-03-29 21:25:50+00
3176	366	31	66.07	USD	1.32	completed	\N	2026-03-30 01:35:07+00
3177	523	52	74.60	EUR	1.87	completed	\N	2026-03-30 13:28:15+00
3178	323	1	104.99	EUR	1.26	completed	\N	2026-03-30 20:47:44+00
3179	261	48	40.55	GBP	0.49	completed	\N	2026-03-30 22:08:43+00
3180	196	10	56.50	GBP	1.02	completed	\N	2026-03-30 23:41:20+00
3181	230	42	9.49	EUR	0.21	completed	\N	2026-03-31 00:39:28+00
3182	157	41	8.58	EUR	0.19	completed	\N	2026-03-31 01:44:30+00
3183	577	5	44.34	USD	0.53	completed	\N	2026-03-31 02:01:23+00
3184	388	52	19.16	USD	0.48	completed	\N	2026-03-31 04:08:19+00
3185	69	55	3262.54	TRY	0.00	failed	insufficient_funds	2026-03-31 04:38:34+00
3186	227	56	25.94	USD	0.39	completed	\N	2026-03-31 04:43:49+00
3187	440	38	52.43	EUR	0.42	completed	\N	2026-03-31 09:21:30+00
3188	76	6	1146.66	TRY	20.64	completed	\N	2026-03-31 09:31:51+00
3189	412	51	152.42	GBP	3.81	completed	\N	2026-03-31 09:51:34+00
3190	465	34	108.55	USD	2.17	completed	\N	2026-03-31 10:03:40+00
3191	116	47	488.96	USD	5.87	completed	\N	2026-03-31 14:31:10+00
3192	64	34	2850.01	TRY	57.00	completed	\N	2026-03-31 16:02:10+00
3193	45	23	47.95	USD	0.48	completed	\N	2026-03-31 20:08:49+00
3194	20	1	29.28	EUR	0.35	completed	\N	2026-04-01 03:36:48+00
3195	80	2	21.80	USD	0.26	completed	\N	2026-04-01 03:52:51+00
3196	459	10	1462.53	TRY	26.33	completed	\N	2026-04-01 04:25:55+00
3197	566	33	86.07	USD	1.72	completed	\N	2026-04-01 08:56:43+00
3198	336	56	769.01	TRY	11.54	completed	\N	2026-04-01 09:22:00+00
3199	468	56	13.64	USD	0.20	completed	\N	2026-04-01 09:45:12+00
3200	381	19	9894.09	TRY	197.88	completed	\N	2026-04-01 21:30:13+00
3201	143	56	8.46	GBP	0.13	completed	\N	2026-04-01 22:18:37+00
3202	319	2	43.70	EUR	0.52	completed	\N	2026-04-02 00:07:10+00
3203	319	7	75.33	EUR	1.36	completed	\N	2026-04-02 01:23:46+00
3204	150	8	1085.93	TRY	19.55	completed	\N	2026-04-02 10:04:06+00
3205	335	27	458.70	EUR	0.00	failed	insufficient_funds	2026-04-02 11:29:07+00
3206	472	6	60.53	EUR	1.09	completed	\N	2026-04-02 13:51:04+00
3207	223	44	8.96	USD	0.20	completed	\N	2026-04-02 14:02:10+00
3208	65	8	59.52	USD	1.07	completed	\N	2026-04-02 16:14:45+00
3209	365	1	123.43	EUR	1.48	completed	\N	2026-04-02 16:16:15+00
3210	15	6	11.88	USD	0.21	completed	\N	2026-04-03 00:56:45+00
3211	208	53	288.05	USD	7.20	completed	\N	2026-04-03 02:40:44+00
3212	164	59	716.69	TRY	10.75	completed	\N	2026-04-03 04:16:17+00
3213	414	2	53.18	EUR	0.64	completed	\N	2026-04-03 07:34:47+00
3214	400	56	19.31	USD	0.29	completed	\N	2026-04-03 07:59:20+00
3215	431	6	82.21	EUR	1.48	completed	\N	2026-04-03 11:43:20+00
3216	445	22	40.19	USD	0.40	completed	\N	2026-04-03 15:16:46+00
3217	538	2	1463.36	TRY	17.56	completed	\N	2026-04-03 17:37:26+00
3218	292	1	47.78	USD	0.57	completed	\N	2026-04-03 18:16:48+00
3219	161	6	18.36	EUR	0.33	completed	\N	2026-04-03 22:59:07+00
3220	243	7	20.03	EUR	0.36	completed	\N	2026-04-03 23:56:56+00
3221	138	27	10873.00	TRY	173.97	completed	\N	2026-04-04 02:57:56+00
3222	576	6	1442.09	TRY	25.96	completed	\N	2026-04-04 05:41:02+00
3223	507	16	21060.12	TRY	421.20	completed	\N	2026-04-04 07:18:54+00
3224	86	44	11.83	GBP	0.26	completed	\N	2026-04-04 13:50:05+00
3225	156	1	1464.91	TRY	17.58	completed	\N	2026-04-04 14:56:02+00
3226	195	45	7.86	EUR	0.17	completed	\N	2026-04-04 15:01:09+00
3227	413	3	146.08	USD	1.75	completed	\N	2026-04-04 18:34:54+00
3228	486	37	154.92	USD	1.24	completed	\N	2026-04-04 20:19:19+00
3229	444	41	402.93	TRY	8.86	completed	\N	2026-04-05 02:19:55+00
3230	342	5	1511.52	TRY	18.14	completed	\N	2026-04-05 06:35:11+00
3231	136	1	62.26	GBP	0.75	completed	\N	2026-04-05 08:48:51+00
3232	418	16	956.50	USD	19.13	completed	\N	2026-04-05 09:58:16+00
3233	355	12	20568.41	TRY	308.53	completed	\N	2026-04-05 13:49:18+00
3234	421	21	45.10	USD	0.45	completed	\N	2026-04-05 17:41:24+00
3235	181	57	9.01	GBP	0.14	completed	\N	2026-04-05 21:29:40+00
3236	505	2	1236.66	TRY	14.84	completed	\N	2026-04-05 22:03:49+00
3237	407	20	152.15	USD	3.04	completed	\N	2026-04-05 22:16:34+00
3238	45	43	6.24	USD	0.14	completed	\N	2026-04-05 22:33:48+00
3239	560	1	48.15	USD	0.58	completed	\N	2026-04-05 22:42:03+00
3240	381	17	3853.72	TRY	77.07	completed	\N	2026-04-06 00:57:07+00
3241	198	18	301.31	EUR	6.03	completed	\N	2026-04-06 02:14:13+00
3242	307	32	179.14	USD	3.58	completed	\N	2026-04-06 06:45:49+00
3243	209	1	1283.75	TRY	15.41	completed	\N	2026-04-06 08:14:09+00
3244	162	36	169.80	USD	1.36	completed	\N	2026-04-06 10:18:43+00
3245	221	42	586.82	TRY	12.91	completed	\N	2026-04-06 17:03:04+00
3246	468	9	39.77	USD	0.72	completed	\N	2026-04-06 19:55:05+00
3247	560	26	639.59	USD	10.23	completed	\N	2026-04-06 20:48:13+00
3248	282	45	15.85	USD	0.35	completed	\N	2026-04-07 03:53:22+00
3249	498	12	658.86	USD	9.88	completed	\N	2026-04-07 06:44:07+00
3250	101	31	28.82	EUR	0.58	completed	\N	2026-04-07 07:29:17+00
3251	169	24	39.56	GBP	0.40	completed	\N	2026-04-07 08:09:56+00
3252	1	1	1679.56	TRY	20.15	completed	\N	2026-04-07 10:38:05+00
3253	383	8	78.91	USD	1.42	completed	\N	2026-04-07 12:04:51+00
3254	245	56	31.72	USD	0.48	completed	\N	2026-04-07 16:56:20+00
3255	185	8	1935.26	TRY	34.83	completed	\N	2026-04-07 18:11:29+00
3256	463	1	19.04	GBP	0.23	completed	\N	2026-04-08 00:11:50+00
3257	366	6	21.24	USD	0.38	completed	\N	2026-04-08 03:02:21+00
3258	390	21	51.93	EUR	0.52	completed	\N	2026-04-08 09:34:01+00
3259	359	21	63.16	USD	0.63	completed	\N	2026-04-08 12:46:52+00
3260	517	32	65.65	USD	1.31	completed	\N	2026-04-08 13:38:49+00
3261	517	3	19.23	USD	0.23	completed	\N	2026-04-08 15:33:43+00
3262	558	58	9.45	GBP	0.14	completed	\N	2026-04-08 19:19:32+00
3263	49	26	361.51	USD	5.78	completed	\N	2026-04-08 19:21:59+00
3264	556	1	66.03	EUR	0.00	refunded	\N	2026-04-08 20:49:29+00
3265	282	60	15.77	USD	0.24	completed	\N	2026-04-08 22:14:37+00
3266	366	18	111.64	USD	2.23	completed	\N	2026-04-09 00:29:30+00
3267	298	1	28.46	USD	0.34	completed	\N	2026-04-09 03:49:08+00
3268	382	26	102.73	GBP	1.64	completed	\N	2026-04-09 07:00:34+00
3269	110	6	20.19	EUR	0.36	completed	\N	2026-04-09 07:38:19+00
3270	300	56	16.82	USD	0.00	failed	card_declined	2026-04-09 12:29:01+00
3271	251	39	106.46	USD	0.85	completed	\N	2026-04-09 15:32:18+00
3272	391	8	1950.07	TRY	35.10	completed	\N	2026-04-09 16:41:54+00
3273	323	6	22.89	EUR	0.41	completed	\N	2026-04-09 17:48:34+00
3274	86	25	20.48	GBP	0.20	completed	\N	2026-04-09 18:45:44+00
3275	361	27	871.39	GBP	0.00	failed	limit_exceeded	2026-04-09 21:37:59+00
3276	248	41	6.18	USD	0.14	completed	\N	2026-04-10 07:32:42+00
3277	551	51	121.97	USD	3.05	completed	\N	2026-04-10 08:20:18+00
3278	364	10	17.59	EUR	0.32	completed	\N	2026-04-10 08:44:44+00
3279	217	3	38.36	EUR	0.46	completed	\N	2026-04-10 10:27:34+00
3280	22	42	9.39	EUR	0.21	completed	\N	2026-04-10 11:13:39+00
3281	319	31	184.78	EUR	3.70	completed	\N	2026-04-10 17:06:38+00
3282	148	56	10.97	GBP	0.16	completed	\N	2026-04-10 17:25:13+00
3283	536	41	13.68	USD	0.30	completed	\N	2026-04-10 22:34:26+00
3284	178	2	34.98	EUR	0.42	completed	\N	2026-04-11 01:35:09+00
3285	533	37	185.50	GBP	0.00	failed	insufficient_funds	2026-04-11 05:20:51+00
3286	271	31	42.58	GBP	0.85	completed	\N	2026-04-11 05:51:52+00
3287	505	42	723.24	TRY	15.91	completed	\N	2026-04-11 06:13:41+00
3288	137	17	144.82	EUR	2.90	completed	\N	2026-04-11 09:47:27+00
3289	253	6	943.36	TRY	16.98	completed	\N	2026-04-11 15:39:10+00
3290	505	22	1753.82	TRY	17.54	completed	\N	2026-04-11 18:43:10+00
3291	261	53	41.24	GBP	1.03	completed	\N	2026-04-12 03:48:00+00
3292	359	27	251.18	USD	4.02	completed	\N	2026-04-12 05:11:54+00
3293	100	57	11.20	USD	0.17	completed	\N	2026-04-12 05:44:53+00
3294	576	54	5021.04	TRY	125.53	completed	\N	2026-04-12 10:02:16+00
3295	530	37	124.47	USD	1.00	completed	\N	2026-04-12 10:51:04+00
3296	517	3	25.52	USD	0.31	completed	\N	2026-04-12 12:01:32+00
3297	54	51	50.39	EUR	0.00	failed	limit_exceeded	2026-04-12 13:45:29+00
3298	355	31	4923.06	TRY	98.46	completed	\N	2026-04-12 16:40:27+00
3299	345	3	20.35	USD	0.24	completed	\N	2026-04-12 20:48:35+00
3300	559	28	61215.35	TRY	0.00	failed	insufficient_funds	2026-04-13 01:13:53+00
3301	164	11	9307.14	TRY	139.61	completed	\N	2026-04-13 01:27:02+00
3302	385	12	531.93	EUR	7.98	completed	\N	2026-04-13 06:40:54+00
3303	401	5	61.98	EUR	0.74	completed	\N	2026-04-13 07:07:15+00
3304	401	31	48.84	EUR	0.98	completed	\N	2026-04-13 07:16:44+00
3305	382	45	16.25	GBP	0.36	completed	\N	2026-04-13 10:03:24+00
3306	269	12	1919.43	USD	0.00	failed	insufficient_funds	2026-04-13 12:27:17+00
3307	440	56	7.95	EUR	0.12	completed	\N	2026-04-13 23:07:17+00
3308	514	1	1723.72	TRY	20.68	completed	\N	2026-04-14 01:55:06+00
3309	461	41	12.03	USD	0.26	completed	\N	2026-04-14 02:42:44+00
3310	138	31	3221.42	TRY	64.43	completed	\N	2026-04-14 04:02:25+00
3311	145	37	74.88	EUR	0.60	completed	\N	2026-04-14 09:45:08+00
3312	412	54	179.71	GBP	4.49	completed	\N	2026-04-14 12:34:03+00
3313	107	4	42.57	USD	0.51	completed	\N	2026-04-14 13:08:45+00
3314	217	51	172.34	EUR	4.31	completed	\N	2026-04-14 13:16:23+00
3315	164	40	3807.38	TRY	30.46	completed	\N	2026-04-14 14:04:33+00
3316	192	17	385.44	EUR	7.71	completed	\N	2026-04-15 00:33:00+00
3317	473	1	37.76	USD	0.45	completed	\N	2026-04-15 01:57:59+00
3318	308	8	26.34	USD	0.47	completed	\N	2026-04-15 03:36:58+00
3319	14	12	162.75	EUR	2.44	completed	\N	2026-04-15 03:39:06+00
3320	204	11	413.50	EUR	6.20	completed	\N	2026-04-15 08:55:50+00
3321	324	32	68.08	USD	1.36	completed	\N	2026-04-15 09:38:06+00
3322	380	4	1822.74	TRY	21.87	completed	\N	2026-04-15 10:05:54+00
3323	327	43	488.73	TRY	10.75	completed	\N	2026-04-15 17:29:09+00
3324	26	12	657.73	USD	9.87	completed	\N	2026-04-15 20:01:20+00
3325	150	46	8621.69	TRY	103.46	completed	\N	2026-04-15 20:07:23+00
3326	111	6	17.31	USD	0.00	failed	card_declined	2026-04-15 20:23:20+00
3327	429	9	24.53	EUR	0.44	completed	\N	2026-04-16 02:37:42+00
3328	85	11	8977.77	TRY	134.67	completed	\N	2026-04-16 04:56:09+00
3329	73	42	269.59	TRY	5.93	completed	\N	2026-04-16 08:32:17+00
3330	250	56	886.24	TRY	13.29	completed	\N	2026-04-16 15:17:31+00
3331	100	6	86.52	USD	1.56	completed	\N	2026-04-16 16:31:00+00
3332	502	6	2696.69	TRY	48.54	completed	\N	2026-04-16 22:22:23+00
3333	494	1	75.28	USD	0.90	completed	\N	2026-04-16 23:55:49+00
3334	162	54	127.79	USD	3.19	completed	\N	2026-04-17 00:01:15+00
3335	58	40	80.94	GBP	0.65	completed	\N	2026-04-17 01:46:02+00
3336	552	46	92.05	USD	1.10	completed	\N	2026-04-17 02:50:21+00
3337	69	45	446.99	TRY	9.83	completed	\N	2026-04-17 04:35:06+00
3338	417	23	32.14	GBP	0.32	completed	\N	2026-04-17 05:29:26+00
3339	469	52	49.80	USD	1.25	completed	\N	2026-04-17 05:40:31+00
3340	388	36	170.85	USD	0.00	failed	insufficient_funds	2026-04-17 08:37:44+00
3341	421	16	346.94	USD	6.94	completed	\N	2026-04-17 09:29:22+00
3342	56	27	339.41	USD	5.43	completed	\N	2026-04-17 11:40:36+00
3343	407	18	566.61	USD	11.33	completed	\N	2026-04-17 15:13:11+00
3344	390	26	967.57	EUR	15.48	completed	\N	2026-04-17 16:17:17+00
3345	51	7	30.58	EUR	0.55	completed	\N	2026-04-17 17:06:24+00
3346	412	12	122.68	GBP	1.84	completed	\N	2026-04-17 22:28:32+00
3347	481	12	887.08	USD	0.00	refunded	\N	2026-04-17 23:32:31+00
3348	44	56	446.75	TRY	6.70	completed	\N	2026-04-18 03:31:52+00
3349	10	6	398.16	TRY	7.17	completed	\N	2026-04-18 06:27:46+00
3350	551	11	4046.47	USD	60.70	completed	\N	2026-04-18 11:12:37+00
3351	474	56	44.97	USD	0.67	completed	\N	2026-04-18 12:12:45+00
3352	321	51	35.74	EUR	0.89	completed	\N	2026-04-18 15:50:23+00
3353	86	9	25.95	GBP	0.47	completed	\N	2026-04-18 16:00:02+00
3354	261	1	59.54	GBP	0.71	completed	\N	2026-04-18 19:23:56+00
3355	256	56	540.51	TRY	8.11	completed	\N	2026-04-18 20:03:03+00
3356	319	18	153.81	EUR	3.08	completed	\N	2026-04-18 20:39:35+00
3357	417	24	52.22	GBP	0.52	completed	\N	2026-04-19 01:13:39+00
3358	35	22	32.91	EUR	0.33	completed	\N	2026-04-19 08:57:27+00
3359	294	41	9.51	USD	0.21	completed	\N	2026-04-19 10:18:11+00
3360	342	36	3917.24	TRY	31.34	completed	\N	2026-04-19 13:25:19+00
3361	84	20	20415.35	TRY	408.31	completed	\N	2026-04-19 15:16:09+00
3362	191	14	1842.38	USD	27.64	completed	\N	2026-04-19 16:53:11+00
3363	88	4	36.84	EUR	0.44	completed	\N	2026-04-19 17:52:02+00
3364	97	1	17.26	EUR	0.21	completed	\N	2026-04-19 18:37:12+00
3365	161	36	164.12	EUR	1.31	completed	\N	2026-04-19 19:35:32+00
3366	473	28	329.98	USD	5.28	completed	\N	2026-04-19 20:13:56+00
3367	230	1	47.64	EUR	0.57	completed	\N	2026-04-19 21:24:07+00
3368	51	9	108.64	EUR	1.96	completed	\N	2026-04-20 06:34:18+00
3369	437	21	75.95	EUR	0.76	completed	\N	2026-04-20 09:46:53+00
3370	302	29	255.96	EUR	4.10	completed	\N	2026-04-20 11:51:39+00
3371	560	16	253.21	USD	5.06	completed	\N	2026-04-20 15:25:25+00
3372	561	2	49.98	EUR	0.00	failed	insufficient_funds	2026-04-20 16:17:04+00
3373	123	16	23084.73	TRY	461.69	completed	\N	2026-04-20 16:49:05+00
3374	230	2	42.10	EUR	0.51	completed	\N	2026-04-20 18:40:55+00
3375	200	36	43.05	USD	0.00	failed	fraud_suspected	2026-04-21 08:07:47+00
3376	131	4	12.51	EUR	0.00	refunded	\N	2026-04-21 09:26:44+00
3377	457	2	21.11	GBP	0.25	completed	\N	2026-04-21 11:47:08+00
3378	81	5	69.52	USD	0.83	completed	\N	2026-04-21 11:58:06+00
3379	468	14	755.98	USD	0.00	refunded	\N	2026-04-21 18:17:28+00
3380	133	27	518.64	EUR	8.30	completed	\N	2026-04-21 18:40:47+00
3381	206	1	30.31	USD	0.36	completed	\N	2026-04-21 20:58:25+00
3382	355	6	1252.99	TRY	22.55	completed	\N	2026-04-21 21:18:21+00
3383	29	28	453.00	EUR	0.00	failed	fraud_suspected	2026-04-22 00:09:08+00
3384	116	57	15.61	USD	0.23	completed	\N	2026-04-22 03:36:33+00
3385	555	56	5.97	USD	0.09	completed	\N	2026-04-22 04:12:21+00
3386	153	33	89.40	GBP	1.79	completed	\N	2026-04-22 10:53:37+00
3387	278	7	51.01	USD	0.92	completed	\N	2026-04-22 11:45:58+00
3388	169	6	47.87	GBP	0.86	completed	\N	2026-04-22 11:58:00+00
3389	290	4	34.39	USD	0.41	completed	\N	2026-04-22 13:07:20+00
3390	470	22	41.07	USD	0.41	completed	\N	2026-04-22 15:44:01+00
3391	166	1	813.97	TRY	9.77	completed	\N	2026-04-22 17:04:39+00
3392	237	2	36.66	EUR	0.44	completed	\N	2026-04-22 17:20:40+00
3393	336	42	534.97	TRY	11.77	completed	\N	2026-04-22 18:26:14+00
3394	158	47	191.33	USD	2.30	completed	\N	2026-04-22 20:09:36+00
3395	188	19	140.08	EUR	2.80	completed	\N	2026-04-23 00:02:59+00
3396	225	1	28.62	EUR	0.34	completed	\N	2026-04-23 02:28:49+00
3397	164	6	1734.98	TRY	31.23	completed	\N	2026-04-23 07:32:48+00
3398	576	18	11733.09	TRY	0.00	failed	insufficient_funds	2026-04-23 11:39:27+00
3399	344	25	33.69	EUR	0.34	completed	\N	2026-04-23 12:34:49+00
3400	319	22	132.96	EUR	1.33	completed	\N	2026-04-23 14:42:09+00
3401	397	47	97.68	USD	1.17	completed	\N	2026-04-23 17:17:12+00
3402	335	53	80.14	EUR	2.00	completed	\N	2026-04-23 22:42:18+00
3403	269	10	40.50	USD	0.73	completed	\N	2026-04-23 22:50:35+00
3404	230	47	82.62	EUR	0.99	completed	\N	2026-04-23 23:14:21+00
3405	406	47	136.71	GBP	1.64	completed	\N	2026-04-24 00:27:30+00
3406	516	36	93.28	USD	0.75	completed	\N	2026-04-24 04:13:50+00
3407	10	1	3185.33	TRY	38.22	completed	\N	2026-04-24 06:43:01+00
3408	533	51	40.64	GBP	1.02	completed	\N	2026-04-24 06:53:08+00
3409	536	5	92.08	USD	1.10	completed	\N	2026-04-24 10:35:46+00
3410	507	1	1833.51	TRY	22.00	completed	\N	2026-04-24 13:11:58+00
3411	411	37	55.61	EUR	0.44	completed	\N	2026-04-24 16:09:09+00
3412	409	1	15.53	EUR	0.00	failed	card_declined	2026-04-24 21:45:56+00
3413	502	7	1153.17	TRY	20.76	completed	\N	2026-04-25 01:31:42+00
3414	190	5	2245.15	TRY	26.94	completed	\N	2026-04-25 04:34:22+00
3415	267	36	50.58	USD	0.40	completed	\N	2026-04-25 06:58:24+00
3416	379	52	155.66	USD	3.89	completed	\N	2026-04-25 07:10:27+00
3417	151	11	798.37	USD	11.98	completed	\N	2026-04-25 13:41:19+00
3418	139	56	11.22	GBP	0.17	completed	\N	2026-04-25 16:14:34+00
3419	81	41	13.41	USD	0.30	completed	\N	2026-04-25 17:37:26+00
3420	560	54	62.91	USD	1.57	completed	\N	2026-04-25 18:36:45+00
3421	391	57	976.65	TRY	14.65	completed	\N	2026-04-25 19:13:12+00
3422	81	6	28.99	USD	0.52	completed	\N	2026-04-25 21:57:49+00
3423	196	5	71.31	GBP	0.86	completed	\N	2026-04-26 06:06:13+00
3424	5	31	3778.08	TRY	75.56	completed	\N	2026-04-26 08:15:26+00
3425	183	41	5.79	USD	0.13	completed	\N	2026-04-26 10:35:25+00
3426	96	56	20.76	USD	0.31	completed	\N	2026-04-26 11:33:39+00
3427	157	10	44.73	EUR	0.81	completed	\N	2026-04-26 21:24:42+00
3428	196	3	25.23	GBP	0.30	completed	\N	2026-04-26 21:39:32+00
3429	400	60	27.34	USD	0.41	completed	\N	2026-04-26 22:06:25+00
3430	375	37	153.21	USD	1.23	completed	\N	2026-04-26 22:51:23+00
3431	344	56	12.23	EUR	0.00	refunded	\N	2026-04-27 02:56:12+00
3432	536	14	511.58	USD	0.00	failed	insufficient_funds	2026-04-27 03:45:13+00
3433	376	27	223.62	GBP	0.00	failed	card_declined	2026-04-27 05:57:00+00
3434	549	21	73.16	GBP	0.73	completed	\N	2026-04-27 11:43:43+00
3435	505	56	685.28	TRY	0.00	failed	card_declined	2026-04-27 20:29:32+00
3436	194	32	111.62	USD	2.23	completed	\N	2026-04-27 21:55:18+00
3437	35	26	375.59	EUR	6.01	completed	\N	2026-04-28 00:44:51+00
3438	383	31	50.16	USD	1.00	completed	\N	2026-04-28 05:01:35+00
3439	166	1	2282.62	TRY	27.39	completed	\N	2026-04-28 05:09:21+00
3440	345	33	62.87	USD	1.26	completed	\N	2026-04-28 14:59:57+00
3441	428	34	16.20	USD	0.32	completed	\N	2026-04-28 17:27:02+00
3442	533	16	311.01	GBP	6.22	completed	\N	2026-04-28 18:59:15+00
3443	104	58	6.62	USD	0.10	completed	\N	2026-04-28 20:40:11+00
3444	129	22	66.49	USD	0.66	completed	\N	2026-04-29 00:31:27+00
3445	499	33	73.72	EUR	1.47	completed	\N	2026-04-29 06:41:01+00
3446	489	58	40.73	GBP	0.61	completed	\N	2026-04-29 06:45:36+00
3447	245	22	46.52	USD	0.47	completed	\N	2026-04-29 08:53:26+00
3448	499	24	103.55	EUR	1.04	completed	\N	2026-04-29 12:10:47+00
3449	266	7	81.08	EUR	1.46	completed	\N	2026-04-29 14:51:39+00
3450	451	5	25.51	USD	0.31	completed	\N	2026-04-29 19:20:12+00
3451	9	58	16.28	EUR	0.24	completed	\N	2026-04-29 20:36:25+00
3452	414	39	88.24	EUR	0.71	completed	\N	2026-04-29 20:36:28+00
3453	560	11	601.39	USD	9.02	completed	\N	2026-04-29 21:57:16+00
3454	547	25	59.39	USD	0.59	completed	\N	2026-04-30 04:07:25+00
3455	9	26	145.48	EUR	2.33	completed	\N	2026-04-30 05:38:19+00
3456	479	52	978.03	TRY	24.45	completed	\N	2026-04-30 08:23:10+00
3457	137	31	108.75	EUR	2.18	completed	\N	2026-04-30 16:02:01+00
3458	73	14	12601.34	TRY	189.02	completed	\N	2026-04-30 16:59:48+00
3459	88	26	71.32	EUR	1.14	completed	\N	2026-04-30 17:25:48+00
3460	96	3	50.72	USD	0.61	completed	\N	2026-04-30 19:38:27+00
3461	276	31	198.42	USD	3.97	completed	\N	2026-04-30 20:00:31+00
3462	451	17	128.27	USD	2.57	completed	\N	2026-04-30 22:09:51+00
3463	526	31	2911.20	TRY	58.22	completed	\N	2026-04-30 23:08:42+00
3464	81	19	322.09	USD	6.44	completed	\N	2026-04-30 23:28:36+00
3465	387	4	71.96	GBP	0.86	completed	\N	2026-05-01 03:08:37+00
3466	84	3	2731.69	TRY	32.78	completed	\N	2026-05-01 04:52:43+00
3467	411	34	97.75	EUR	1.96	completed	\N	2026-05-01 09:13:15+00
3468	360	43	20.10	EUR	0.44	completed	\N	2026-05-01 09:58:01+00
3469	518	1	22.73	USD	0.27	completed	\N	2026-05-01 13:04:36+00
3470	320	42	27.68	USD	0.61	completed	\N	2026-05-01 21:59:01+00
3471	148	7	42.09	GBP	0.76	completed	\N	2026-05-02 01:02:23+00
3472	301	21	36.57	EUR	0.37	completed	\N	2026-05-02 02:36:30+00
3473	269	36	110.00	USD	0.88	completed	\N	2026-05-02 03:01:55+00
3474	246	7	34.80	EUR	0.63	completed	\N	2026-05-02 10:02:29+00
3475	555	2	45.56	USD	0.55	completed	\N	2026-05-02 11:29:17+00
3476	434	23	2759.61	TRY	27.60	completed	\N	2026-05-02 14:43:05+00
3477	499	26	267.87	EUR	4.29	completed	\N	2026-05-02 20:50:27+00
3478	384	20	99.94	GBP	2.00	completed	\N	2026-05-02 22:50:08+00
3479	197	4	38.68	USD	0.00	refunded	\N	2026-05-03 07:58:21+00
3480	188	38	219.68	EUR	1.76	completed	\N	2026-05-03 09:47:19+00
3481	1	43	473.51	TRY	10.42	completed	\N	2026-05-03 11:32:32+00
3482	66	7	65.36	EUR	1.18	completed	\N	2026-05-03 12:59:54+00
3483	540	21	51.05	USD	0.51	completed	\N	2026-05-03 13:59:09+00
3484	181	7	11.91	GBP	0.21	completed	\N	2026-05-03 14:47:47+00
3485	142	9	23.07	USD	0.42	completed	\N	2026-05-03 15:56:44+00
3486	210	22	50.91	USD	0.51	completed	\N	2026-05-03 20:30:14+00
3487	88	17	716.30	EUR	14.33	completed	\N	2026-05-03 21:38:46+00
3488	407	50	110.98	USD	1.33	completed	\N	2026-05-04 01:58:14+00
3489	371	3	41.96	EUR	0.50	completed	\N	2026-05-04 10:19:52+00
3490	348	6	51.50	USD	0.93	completed	\N	2026-05-04 13:39:35+00
3491	568	34	29.62	USD	0.59	completed	\N	2026-05-04 14:25:32+00
3492	198	36	108.65	EUR	0.87	completed	\N	2026-05-04 18:22:15+00
3493	203	3	27.73	USD	0.33	completed	\N	2026-05-04 18:53:53+00
3494	215	52	155.20	GBP	3.88	completed	\N	2026-05-04 19:51:24+00
3495	3	41	9.59	EUR	0.21	completed	\N	2026-05-04 20:48:16+00
3496	442	1	41.11	USD	0.49	completed	\N	2026-05-05 03:53:14+00
3497	83	33	166.19	EUR	3.32	completed	\N	2026-05-05 04:59:07+00
3498	219	37	112.74	USD	0.90	completed	\N	2026-05-05 07:51:31+00
3499	299	1	27.66	EUR	0.33	completed	\N	2026-05-05 07:54:17+00
3500	312	3	1253.73	TRY	15.04	completed	\N	2026-05-05 08:12:02+00
3501	475	39	2489.75	TRY	19.92	completed	\N	2026-05-05 12:50:02+00
3502	158	4	79.96	USD	0.96	completed	\N	2026-05-05 17:20:55+00
3503	259	42	14.41	EUR	0.32	completed	\N	2026-05-05 17:23:08+00
3504	455	20	323.19	EUR	6.46	completed	\N	2026-05-05 19:05:58+00
3505	285	21	47.71	GBP	0.48	completed	\N	2026-05-05 19:46:10+00
3506	22	6	40.09	EUR	0.72	completed	\N	2026-05-05 21:02:12+00
3507	406	9	20.96	GBP	0.38	completed	\N	2026-05-05 21:09:37+00
3508	96	47	150.31	USD	1.80	completed	\N	2026-05-05 22:50:54+00
3509	269	56	17.25	USD	0.26	completed	\N	2026-05-05 23:26:36+00
3510	191	37	135.65	USD	1.09	completed	\N	2026-05-06 04:22:27+00
3511	577	15	375.75	USD	5.64	completed	\N	2026-05-06 05:39:24+00
3512	412	22	78.74	GBP	0.79	completed	\N	2026-05-06 08:08:37+00
3513	580	17	211.35	GBP	4.23	completed	\N	2026-05-06 09:10:43+00
3514	425	53	41.41	USD	1.04	completed	\N	2026-05-06 09:44:56+00
3515	78	3	64.41	EUR	0.77	completed	\N	2026-05-06 16:15:25+00
3516	583	23	52.22	USD	0.52	completed	\N	2026-05-06 16:37:37+00
3517	271	22	67.57	GBP	0.68	completed	\N	2026-05-06 21:30:20+00
3518	411	9	27.19	EUR	0.49	completed	\N	2026-05-06 22:42:20+00
3519	417	11	1126.33	GBP	16.89	completed	\N	2026-05-06 23:36:36+00
3520	395	57	24.37	GBP	0.37	completed	\N	2026-05-07 01:59:07+00
3521	585	8	43.50	GBP	0.78	completed	\N	2026-05-07 02:51:17+00
3522	349	56	1093.64	TRY	16.40	completed	\N	2026-05-07 13:26:15+00
3523	176	21	1848.58	TRY	18.49	completed	\N	2026-05-07 14:42:29+00
3524	15	60	45.21	USD	0.00	refunded	\N	2026-05-07 22:04:28+00
3525	355	27	60685.07	TRY	970.96	completed	\N	2026-05-07 22:13:29+00
3526	324	56	30.92	USD	0.46	completed	\N	2026-05-07 23:30:51+00
3527	440	1	20.27	EUR	0.24	completed	\N	2026-05-08 03:05:40+00
3528	371	36	128.37	EUR	1.03	completed	\N	2026-05-08 05:47:31+00
3529	202	56	15.26	EUR	0.23	completed	\N	2026-05-08 13:18:16+00
3530	396	27	1130.26	GBP	18.08	completed	\N	2026-05-08 14:16:05+00
3531	479	1	1029.96	TRY	12.36	completed	\N	2026-05-08 14:21:49+00
3532	321	17	604.31	EUR	0.00	failed	insufficient_funds	2026-05-08 14:36:56+00
3533	9	2	31.15	EUR	0.37	completed	\N	2026-05-08 14:48:27+00
3534	223	36	262.65	USD	2.10	completed	\N	2026-05-08 16:45:34+00
3535	554	57	348.22	TRY	5.22	completed	\N	2026-05-08 17:02:30+00
3536	106	32	52.14	USD	1.04	completed	\N	2026-05-08 17:48:45+00
3537	453	34	2318.62	TRY	46.37	completed	\N	2026-05-08 20:36:20+00
3538	85	7	2182.48	TRY	39.28	completed	\N	2026-05-08 22:00:06+00
3539	543	2	39.69	USD	0.48	completed	\N	2026-05-09 01:39:58+00
3540	210	12	322.75	USD	4.84	completed	\N	2026-05-09 03:54:21+00
3541	132	36	103.14	USD	0.83	completed	\N	2026-05-09 11:18:10+00
3542	116	56	42.72	USD	0.64	completed	\N	2026-05-09 15:14:28+00
3543	392	28	2082.07	USD	33.31	completed	\N	2026-05-09 15:34:39+00
3544	66	11	960.70	EUR	14.41	completed	\N	2026-05-09 15:39:49+00
3545	373	31	211.72	USD	4.23	completed	\N	2026-05-10 00:40:08+00
3546	422	46	36.07	USD	0.43	completed	\N	2026-05-10 03:13:34+00
3547	232	3	30.58	USD	0.37	completed	\N	2026-05-10 04:12:31+00
3548	82	53	92.70	EUR	2.32	completed	\N	2026-05-10 18:16:52+00
3549	559	23	2315.75	TRY	23.16	completed	\N	2026-05-10 20:06:21+00
3550	563	52	91.43	USD	2.29	completed	\N	2026-05-10 20:20:47+00
3551	8	16	8901.89	TRY	178.04	completed	\N	2026-05-11 12:58:15+00
3552	82	53	384.56	EUR	9.61	completed	\N	2026-05-11 15:38:01+00
3553	129	33	191.87	USD	0.00	failed	insufficient_funds	2026-05-11 17:29:25+00
3554	535	42	29.11	USD	0.64	completed	\N	2026-05-11 18:13:24+00
3555	137	21	54.78	EUR	0.55	completed	\N	2026-05-12 01:31:50+00
3556	393	6	18.49	EUR	0.33	completed	\N	2026-05-12 02:46:58+00
3557	446	44	15.32	USD	0.34	completed	\N	2026-05-12 10:05:45+00
3558	323	31	110.06	EUR	2.20	completed	\N	2026-05-12 11:41:23+00
3559	255	1	88.18	USD	1.06	completed	\N	2026-05-12 18:04:50+00
3560	547	10	60.49	USD	1.09	completed	\N	2026-05-12 21:25:49+00
3561	348	31	47.80	USD	0.96	completed	\N	2026-05-12 22:48:57+00
3562	524	24	36.89	EUR	0.37	completed	\N	2026-05-13 02:41:40+00
3563	54	57	53.38	EUR	0.80	completed	\N	2026-05-13 06:08:19+00
3564	264	1	29.13	USD	0.35	completed	\N	2026-05-13 06:27:26+00
3565	203	56	27.08	USD	0.41	completed	\N	2026-05-13 08:34:40+00
3566	20	1	35.86	EUR	0.43	completed	\N	2026-05-13 08:43:52+00
3567	251	4	47.34	USD	0.57	completed	\N	2026-05-13 09:24:04+00
3568	17	27	485.68	EUR	7.77	completed	\N	2026-05-13 11:17:15+00
3569	328	25	36.28	EUR	0.36	completed	\N	2026-05-13 22:12:52+00
3570	285	3	10.28	GBP	0.12	completed	\N	2026-05-13 23:02:50+00
3571	411	56	18.92	EUR	0.28	completed	\N	2026-05-14 02:33:33+00
3572	251	21	84.49	USD	0.84	completed	\N	2026-05-14 02:41:19+00
3573	235	41	32.27	USD	0.71	completed	\N	2026-05-14 06:27:30+00
3574	289	6	28.06	GBP	0.51	completed	\N	2026-05-14 09:46:38+00
3575	116	11	411.72	USD	6.18	completed	\N	2026-05-14 10:11:15+00
3576	246	51	54.84	EUR	1.37	completed	\N	2026-05-14 12:23:33+00
3577	49	41	32.64	USD	0.72	completed	\N	2026-05-14 22:05:22+00
3578	325	2	21.23	USD	0.25	completed	\N	2026-05-14 22:07:47+00
3579	324	30	251.55	USD	4.02	completed	\N	2026-05-14 23:47:18+00
3580	210	31	41.84	USD	0.84	completed	\N	2026-05-15 00:11:36+00
3581	489	3	34.64	GBP	0.42	completed	\N	2026-05-15 01:38:11+00
3582	85	22	2318.03	TRY	23.18	completed	\N	2026-05-15 01:40:28+00
3583	392	12	3198.42	USD	47.98	completed	\N	2026-05-15 03:30:26+00
3584	373	15	863.02	USD	12.95	completed	\N	2026-05-15 04:53:15+00
3585	290	36	96.35	USD	0.77	completed	\N	2026-05-15 05:27:37+00
3586	305	56	339.27	TRY	5.09	completed	\N	2026-05-15 05:29:58+00
3587	407	56	3.11	USD	0.05	completed	\N	2026-05-15 12:46:17+00
3588	335	4	36.17	EUR	0.43	completed	\N	2026-05-15 16:47:42+00
3589	479	5	891.14	TRY	10.69	completed	\N	2026-05-15 19:22:35+00
3590	550	16	564.58	EUR	0.00	refunded	\N	2026-05-15 22:48:51+00
3591	399	26	221.04	EUR	3.54	completed	\N	2026-05-16 04:52:00+00
3592	533	52	95.89	GBP	2.40	completed	\N	2026-05-16 08:08:15+00
3593	577	24	78.57	USD	0.79	completed	\N	2026-05-16 13:07:33+00
3594	72	6	20.38	EUR	0.37	completed	\N	2026-05-17 01:30:42+00
3595	319	51	80.72	EUR	2.02	completed	\N	2026-05-17 06:15:09+00
3596	40	18	318.06	USD	6.36	completed	\N	2026-05-17 07:05:17+00
3597	576	16	45307.32	TRY	906.15	completed	\N	2026-05-17 11:56:18+00
3598	406	31	109.64	GBP	2.19	completed	\N	2026-05-17 17:20:32+00
3599	424	1	40.56	EUR	0.49	completed	\N	2026-05-18 00:36:59+00
3600	14	16	582.00	EUR	11.64	completed	\N	2026-05-18 03:28:24+00
3601	26	31	138.60	USD	2.77	completed	\N	2026-05-18 03:58:59+00
3602	454	12	237.63	GBP	3.56	completed	\N	2026-05-18 05:35:29+00
3603	511	7	33.41	EUR	0.60	completed	\N	2026-05-18 05:40:42+00
3604	190	35	4215.67	TRY	0.00	refunded	\N	2026-05-18 09:59:06+00
3605	566	31	69.27	USD	1.39	completed	\N	2026-05-18 12:19:48+00
3606	86	6	25.10	GBP	0.45	completed	\N	2026-05-18 14:07:32+00
3607	54	55	96.08	EUR	2.40	completed	\N	2026-05-18 19:30:04+00
3608	207	13	38409.25	TRY	576.14	completed	\N	2026-05-18 23:26:53+00
3609	231	46	62.48	USD	0.75	completed	\N	2026-05-19 00:48:26+00
3610	324	34	51.33	USD	0.00	failed	card_declined	2026-05-19 01:07:37+00
3611	505	7	1541.54	TRY	0.00	failed	insufficient_funds	2026-05-19 01:33:11+00
3612	163	32	10601.69	TRY	212.03	completed	\N	2026-05-19 07:26:55+00
3613	317	7	108.67	USD	1.96	completed	\N	2026-05-19 09:46:28+00
3614	374	36	4278.39	TRY	34.23	completed	\N	2026-05-19 12:07:59+00
3615	65	16	917.84	USD	18.36	completed	\N	2026-05-19 13:41:07+00
3616	485	1	804.18	TRY	9.65	completed	\N	2026-05-19 22:22:20+00
3617	392	16	453.93	USD	9.08	completed	\N	2026-05-20 01:35:58+00
3618	277	31	116.05	EUR	2.32	completed	\N	2026-05-20 02:13:35+00
3619	379	17	3941.42	USD	78.83	completed	\N	2026-05-20 05:08:58+00
3620	140	46	86.66	EUR	1.04	completed	\N	2026-05-20 06:07:20+00
3621	392	10	28.65	USD	0.52	completed	\N	2026-05-20 06:34:07+00
3622	163	26	4551.17	TRY	72.82	completed	\N	2026-05-20 07:02:43+00
3623	344	46	186.96	EUR	2.24	completed	\N	2026-05-20 12:22:43+00
3624	192	1	57.93	EUR	0.70	completed	\N	2026-05-20 14:10:12+00
3625	526	6	757.96	TRY	13.64	completed	\N	2026-05-20 14:31:01+00
3626	195	26	192.75	EUR	3.08	completed	\N	2026-05-20 16:23:26+00
3627	498	51	65.65	USD	1.64	completed	\N	2026-05-20 20:21:56+00
3628	472	7	136.93	EUR	2.46	completed	\N	2026-05-21 01:56:55+00
3629	45	56	8.68	USD	0.13	completed	\N	2026-05-21 04:45:48+00
3630	117	32	68.14	EUR	1.36	completed	\N	2026-05-21 07:01:57+00
3631	533	39	240.23	GBP	1.92	completed	\N	2026-05-21 09:43:15+00
3632	98	56	21.07	USD	0.32	completed	\N	2026-05-21 11:44:46+00
3633	192	26	975.58	EUR	15.61	completed	\N	2026-05-21 12:26:44+00
3634	554	18	4998.74	TRY	99.97	completed	\N	2026-05-21 16:49:24+00
3635	444	23	1238.57	TRY	12.39	completed	\N	2026-05-21 17:02:58+00
3636	320	38	166.58	USD	1.33	completed	\N	2026-05-21 17:27:31+00
3637	138	56	572.00	TRY	8.58	completed	\N	2026-05-22 00:05:59+00
3638	401	4	34.86	EUR	0.42	completed	\N	2026-05-22 00:20:06+00
3639	21	4	18.85	USD	0.23	completed	\N	2026-05-22 06:47:56+00
3640	276	60	27.87	USD	0.42	completed	\N	2026-05-22 07:29:52+00
3641	6	4	43.16	USD	0.52	completed	\N	2026-05-22 11:00:19+00
3642	149	51	64.76	USD	1.62	completed	\N	2026-05-22 13:43:42+00
3643	141	23	71.40	USD	0.71	completed	\N	2026-05-22 14:18:16+00
3644	346	7	2305.90	TRY	41.51	completed	\N	2026-05-22 15:56:18+00
3645	182	14	63.81	GBP	0.96	completed	\N	2026-05-22 21:14:49+00
3646	511	37	56.80	EUR	0.45	completed	\N	2026-05-22 23:42:13+00
3647	506	22	49.90	USD	0.50	completed	\N	2026-05-23 02:25:15+00
3648	352	32	56.50	USD	0.00	refunded	\N	2026-05-23 03:12:40+00
3649	38	22	31.13	GBP	0.31	completed	\N	2026-05-23 07:51:46+00
3650	116	57	14.52	USD	0.22	completed	\N	2026-05-23 11:06:50+00
3651	56	56	7.00	USD	0.11	completed	\N	2026-05-23 11:23:00+00
3652	501	57	19.05	USD	0.29	completed	\N	2026-05-23 16:19:06+00
3653	160	9	69.76	USD	0.00	failed	card_declined	2026-05-23 16:22:28+00
3654	535	36	70.44	USD	0.56	completed	\N	2026-05-23 18:45:21+00
3655	355	11	11949.64	TRY	179.24	completed	\N	2026-05-23 20:03:12+00
3656	375	3	108.00	USD	1.30	completed	\N	2026-05-23 20:09:56+00
3657	1	2	2334.45	TRY	28.01	completed	\N	2026-05-23 21:54:07+00
3658	562	19	420.09	USD	8.40	completed	\N	2026-05-24 00:38:22+00
3659	190	42	587.27	TRY	0.00	failed	insufficient_funds	2026-05-24 00:47:09+00
3660	304	3	36.05	USD	0.43	completed	\N	2026-05-24 00:47:20+00
3661	559	43	575.45	TRY	12.66	completed	\N	2026-05-24 00:54:30+00
3662	329	46	250.00	EUR	3.00	completed	\N	2026-05-24 06:04:34+00
3663	98	48	40.55	USD	0.49	completed	\N	2026-05-24 19:40:04+00
3664	248	47	125.56	USD	1.51	completed	\N	2026-05-25 00:43:09+00
3665	65	51	112.66	USD	2.82	completed	\N	2026-05-25 01:20:30+00
3666	282	17	195.88	USD	3.92	completed	\N	2026-05-25 06:20:05+00
3667	317	22	115.98	USD	1.16	completed	\N	2026-05-25 12:40:43+00
3668	327	41	274.71	TRY	6.04	completed	\N	2026-05-25 15:51:28+00
3669	153	32	130.89	GBP	2.62	completed	\N	2026-05-25 17:10:56+00
3670	451	58	37.96	USD	0.57	completed	\N	2026-05-25 20:29:15+00
3671	298	7	28.08	USD	0.51	completed	\N	2026-05-25 23:51:14+00
3672	21	41	13.23	USD	0.29	completed	\N	2026-05-26 02:02:51+00
3673	216	1	26.58	GBP	0.32	completed	\N	2026-05-26 02:21:13+00
3674	205	19	105.03	USD	2.10	completed	\N	2026-05-26 02:25:10+00
3675	424	22	58.36	EUR	0.58	completed	\N	2026-05-26 03:53:40+00
3676	569	21	15.04	EUR	0.15	completed	\N	2026-05-26 07:57:53+00
3677	499	3	35.22	EUR	0.42	completed	\N	2026-05-26 08:22:23+00
3678	365	31	321.99	EUR	6.44	completed	\N	2026-05-26 11:32:30+00
3679	269	51	146.75	USD	3.67	completed	\N	2026-05-26 14:23:27+00
3680	127	6	67.77	USD	1.22	completed	\N	2026-05-26 14:30:53+00
3681	327	41	642.57	TRY	14.14	completed	\N	2026-05-26 20:54:58+00
3682	578	15	414.37	EUR	6.22	completed	\N	2026-05-26 22:05:17+00
3683	28	57	20.86	USD	0.31	completed	\N	2026-05-26 23:18:41+00
3684	509	36	161.82	EUR	1.29	completed	\N	2026-05-27 01:49:39+00
3685	115	49	6987.68	TRY	83.85	completed	\N	2026-05-27 06:24:47+00
3686	204	1	74.92	EUR	0.90	completed	\N	2026-05-27 07:49:23+00
3687	59	43	568.65	TRY	12.51	completed	\N	2026-05-27 10:59:13+00
3688	568	4	50.09	USD	0.60	completed	\N	2026-05-27 13:07:24+00
3689	188	26	581.71	EUR	9.31	completed	\N	2026-05-27 14:43:53+00
3690	506	41	10.17	USD	0.22	completed	\N	2026-05-27 16:17:44+00
3691	584	31	98.45	EUR	1.97	completed	\N	2026-05-27 21:37:01+00
3692	174	37	156.88	USD	0.00	refunded	\N	2026-05-27 21:50:56+00
3693	567	60	995.25	TRY	14.93	completed	\N	2026-05-27 21:58:12+00
3694	188	57	18.20	EUR	0.27	completed	\N	2026-05-28 01:39:13+00
3695	41	30	494.71	EUR	7.92	completed	\N	2026-05-28 03:29:56+00
3696	421	11	585.60	USD	0.00	failed	card_declined	2026-05-28 06:30:36+00
3697	86	38	61.07	GBP	0.49	completed	\N	2026-05-28 08:24:28+00
3698	151	24	29.69	USD	0.30	completed	\N	2026-05-28 10:58:51+00
3699	27	4	46.43	EUR	0.56	completed	\N	2026-05-28 21:38:59+00
3700	51	21	93.59	EUR	0.94	completed	\N	2026-05-28 22:56:37+00
3701	96	41	12.85	USD	0.28	completed	\N	2026-05-28 23:38:10+00
3702	112	28	2006.82	USD	0.00	refunded	\N	2026-05-29 04:47:25+00
3703	506	45	14.39	USD	0.32	completed	\N	2026-05-29 09:35:08+00
3704	523	6	77.33	EUR	1.39	completed	\N	2026-05-29 09:51:07+00
3705	543	41	15.80	USD	0.35	completed	\N	2026-05-29 18:02:16+00
3706	174	1	71.65	USD	0.86	completed	\N	2026-05-29 18:08:26+00
3707	199	57	25.54	GBP	0.38	completed	\N	2026-05-29 19:21:51+00
3708	553	42	11.06	EUR	0.24	completed	\N	2026-05-29 21:04:02+00
3709	537	8	19.42	EUR	0.35	completed	\N	2026-05-29 23:01:26+00
3710	436	12	118.03	USD	0.00	failed	card_declined	2026-05-30 00:00:25+00
3711	41	23	60.45	EUR	0.00	failed	fraud_suspected	2026-05-30 00:12:31+00
3712	53	51	246.99	USD	6.17	completed	\N	2026-05-30 02:04:25+00
3713	533	46	83.74	GBP	1.00	completed	\N	2026-05-30 05:16:00+00
3714	379	24	181.43	USD	1.81	completed	\N	2026-05-30 14:00:13+00
3715	127	37	105.63	USD	0.85	completed	\N	2026-05-30 14:22:25+00
3716	157	10	37.59	EUR	0.68	completed	\N	2026-05-30 17:03:46+00
3717	403	6	51.27	USD	0.92	completed	\N	2026-05-30 18:15:57+00
3718	170	22	73.96	USD	0.74	completed	\N	2026-05-30 19:33:46+00
3719	23	46	86.60	USD	1.04	completed	\N	2026-05-30 19:47:07+00
3720	377	6	48.10	USD	0.87	completed	\N	2026-05-30 20:27:00+00
3721	560	56	9.15	USD	0.14	completed	\N	2026-05-30 23:28:35+00
3722	498	14	140.22	USD	2.10	completed	\N	2026-05-31 05:16:12+00
3723	494	23	61.26	USD	0.61	completed	\N	2026-05-31 13:55:38+00
3724	55	6	20.34	EUR	0.37	completed	\N	2026-05-31 14:13:07+00
3725	64	52	1509.18	TRY	37.73	completed	\N	2026-05-31 17:19:19+00
3726	345	41	17.42	USD	0.38	completed	\N	2026-05-31 19:18:27+00
3727	522	60	52.22	EUR	0.78	completed	\N	2026-05-31 20:52:05+00
3728	181	57	33.26	GBP	0.50	completed	\N	2026-05-31 21:43:38+00
3729	174	3	16.58	USD	0.20	completed	\N	2026-05-31 22:09:28+00
3730	175	20	675.30	USD	13.51	completed	\N	2026-06-01 05:39:26+00
3731	432	7	76.40	USD	1.38	completed	\N	2026-06-01 09:44:40+00
3732	569	56	25.37	EUR	0.38	completed	\N	2026-06-01 13:33:54+00
3733	140	1	45.34	EUR	0.54	completed	\N	2026-06-01 16:02:19+00
3734	563	26	231.95	USD	3.71	completed	\N	2026-06-01 16:12:16+00
3735	400	33	98.33	USD	1.97	completed	\N	2026-06-01 17:40:48+00
3736	192	13	473.60	EUR	7.10	completed	\N	2026-06-01 18:04:26+00
3737	543	3	25.66	USD	0.31	completed	\N	2026-06-01 20:32:21+00
3738	564	32	63.59	EUR	1.27	completed	\N	2026-06-01 23:14:27+00
3739	473	7	140.13	USD	2.52	completed	\N	2026-06-02 05:41:41+00
3740	65	51	388.72	USD	9.72	completed	\N	2026-06-02 06:07:40+00
3741	266	27	163.01	EUR	2.61	completed	\N	2026-06-02 07:11:24+00
3742	326	3	2000.36	TRY	24.00	completed	\N	2026-06-02 07:35:13+00
3743	399	56	7.21	EUR	0.11	completed	\N	2026-06-02 10:22:18+00
3744	117	42	9.39	EUR	0.21	completed	\N	2026-06-02 12:23:43+00
3745	571	57	11.17	EUR	0.17	completed	\N	2026-06-02 14:30:38+00
3746	105	2	32.77	EUR	0.39	completed	\N	2026-06-02 15:30:38+00
3747	176	2	3589.92	TRY	43.08	completed	\N	2026-06-02 16:29:06+00
3748	72	48	148.00	EUR	1.78	completed	\N	2026-06-02 16:56:59+00
3749	586	6	37.12	USD	0.67	completed	\N	2026-06-02 20:50:43+00
3750	81	48	328.92	USD	3.95	completed	\N	2026-06-03 00:54:35+00
3751	299	9	30.24	EUR	0.54	completed	\N	2026-06-03 02:53:10+00
3752	307	6	19.71	USD	0.35	completed	\N	2026-06-03 03:20:08+00
3753	115	56	1003.27	TRY	15.05	completed	\N	2026-06-03 03:38:41+00
3754	562	56	5.78	USD	0.00	failed	card_declined	2026-06-03 08:05:28+00
3755	194	33	24.98	USD	0.50	completed	\N	2026-06-03 10:25:56+00
3756	191	16	417.78	USD	8.36	completed	\N	2026-06-03 13:23:17+00
3757	140	9	36.18	EUR	0.65	completed	\N	2026-06-03 15:18:48+00
3758	420	23	66.17	EUR	0.66	completed	\N	2026-06-03 16:26:20+00
3759	514	11	17927.75	TRY	268.92	completed	\N	2026-06-03 17:53:03+00
3760	397	21	45.18	USD	0.45	completed	\N	2026-06-03 19:09:58+00
3761	138	15	40677.59	TRY	610.16	completed	\N	2026-06-03 21:45:07+00
3762	560	31	41.40	USD	0.83	completed	\N	2026-06-04 04:46:37+00
3763	440	8	11.96	EUR	0.22	completed	\N	2026-06-04 07:58:01+00
3764	497	8	8.14	EUR	0.15	completed	\N	2026-06-04 09:50:05+00
3765	387	4	54.11	GBP	0.65	completed	\N	2026-06-04 13:39:17+00
3766	377	26	710.58	USD	11.37	completed	\N	2026-06-04 21:15:57+00
3767	577	7	27.15	USD	0.49	completed	\N	2026-06-05 01:07:27+00
3768	196	17	71.22	GBP	1.42	completed	\N	2026-06-05 07:00:52+00
3769	568	39	116.73	USD	0.93	completed	\N	2026-06-05 08:47:39+00
3770	481	7	32.76	USD	0.59	completed	\N	2026-06-05 11:56:02+00
3771	319	12	3812.28	EUR	57.18	completed	\N	2026-06-05 15:39:07+00
3772	33	7	18.40	EUR	0.33	completed	\N	2026-06-05 18:54:30+00
3773	560	31	109.90	USD	2.20	completed	\N	2026-06-05 19:50:05+00
3774	96	6	23.18	USD	0.42	completed	\N	2026-06-06 00:44:00+00
3775	537	44	10.51	EUR	0.23	completed	\N	2026-06-06 02:41:10+00
3776	190	56	851.90	TRY	12.78	completed	\N	2026-06-06 08:44:17+00
3777	483	23	58.96	USD	0.59	completed	\N	2026-06-06 09:10:13+00
3778	557	42	18.82	USD	0.41	completed	\N	2026-06-06 10:02:30+00
3779	195	27	237.54	EUR	3.80	completed	\N	2026-06-06 14:16:40+00
3780	131	37	90.96	EUR	0.73	completed	\N	2026-06-07 01:52:17+00
3781	257	24	1334.31	TRY	13.34	completed	\N	2026-06-07 06:33:35+00
3782	430	1	2354.57	TRY	28.25	completed	\N	2026-06-07 06:34:16+00
3783	258	21	78.00	USD	0.78	completed	\N	2026-06-07 17:45:31+00
3784	206	22	40.18	USD	0.40	completed	\N	2026-06-07 20:51:46+00
3785	132	14	577.56	USD	8.66	completed	\N	2026-06-07 22:31:33+00
3786	376	4	43.98	GBP	0.53	completed	\N	2026-06-07 23:00:16+00
3787	523	23	111.58	EUR	1.12	completed	\N	2026-06-07 23:01:51+00
3788	206	26	706.56	USD	11.30	completed	\N	2026-06-08 05:14:40+00
3789	96	37	94.47	USD	0.76	completed	\N	2026-06-08 06:37:57+00
3790	82	16	116.49	EUR	2.33	completed	\N	2026-06-08 09:58:02+00
3791	164	53	20131.68	TRY	503.29	completed	\N	2026-06-08 10:15:36+00
3792	88	30	659.70	EUR	10.56	completed	\N	2026-06-08 13:40:11+00
3793	23	39	128.81	USD	1.03	completed	\N	2026-06-08 22:12:51+00
3794	137	6	61.92	EUR	1.11	completed	\N	2026-06-09 05:20:47+00
3795	326	57	831.72	TRY	12.48	completed	\N	2026-06-09 09:26:12+00
3796	233	1	1386.52	TRY	16.64	completed	\N	2026-06-09 10:03:51+00
3797	255	51	46.37	USD	0.00	failed	limit_exceeded	2026-06-09 16:17:12+00
3798	273	9	5492.46	TRY	98.86	completed	\N	2026-06-09 17:23:50+00
3799	368	4	76.29	USD	0.92	completed	\N	2026-06-10 01:26:40+00
3800	421	12	156.88	USD	2.35	completed	\N	2026-06-10 01:42:18+00
3801	231	56	23.28	USD	0.35	completed	\N	2026-06-10 04:32:53+00
3802	364	10	39.26	EUR	0.71	completed	\N	2026-06-10 05:54:47+00
3803	119	3	64.34	EUR	0.77	completed	\N	2026-06-10 06:01:57+00
3804	506	11	891.34	USD	13.37	completed	\N	2026-06-10 13:10:36+00
3805	85	42	469.58	TRY	10.33	completed	\N	2026-06-10 13:16:28+00
3806	258	24	65.97	USD	0.66	completed	\N	2026-06-10 15:19:07+00
3807	559	36	7342.96	TRY	58.74	completed	\N	2026-06-10 17:20:56+00
3808	444	2	1386.68	TRY	0.00	refunded	\N	2026-06-10 19:22:19+00
3809	533	21	52.86	GBP	0.53	completed	\N	2026-06-10 23:30:55+00
3810	22	1	52.60	EUR	0.63	completed	\N	2026-06-11 02:59:20+00
3811	216	7	43.71	GBP	0.79	completed	\N	2026-06-11 03:09:48+00
3812	272	3	28.96	USD	0.35	completed	\N	2026-06-11 04:32:50+00
3813	361	17	328.06	GBP	6.56	completed	\N	2026-06-11 04:48:09+00
3814	459	52	1131.14	TRY	0.00	failed	card_declined	2026-06-11 08:56:46+00
3815	84	57	640.57	TRY	9.61	completed	\N	2026-06-11 11:57:04+00
3816	30	27	938.90	USD	0.00	failed	insufficient_funds	2026-06-11 18:50:03+00
3817	311	9	38.23	USD	0.69	completed	\N	2026-06-11 20:14:00+00
3818	529	16	440.12	EUR	8.80	completed	\N	2026-06-11 21:31:10+00
3819	53	55	63.72	USD	1.59	completed	\N	2026-06-12 00:59:45+00
3820	508	57	920.50	TRY	13.81	completed	\N	2026-06-12 01:40:34+00
3821	418	46	98.52	USD	0.00	failed	card_declined	2026-06-12 07:38:18+00
3822	117	3	23.26	EUR	0.28	completed	\N	2026-06-12 18:16:50+00
3823	365	24	44.24	EUR	0.44	completed	\N	2026-06-12 18:25:29+00
3824	334	56	19.97	USD	0.30	completed	\N	2026-06-12 18:41:42+00
3825	8	51	1483.90	TRY	37.10	completed	\N	2026-06-13 01:35:46+00
3826	329	56	10.94	EUR	0.16	completed	\N	2026-06-13 05:23:28+00
3827	559	30	5951.80	TRY	95.23	completed	\N	2026-06-13 07:00:11+00
3828	498	30	251.15	USD	4.02	completed	\N	2026-06-13 07:10:32+00
3829	207	41	851.07	TRY	18.72	completed	\N	2026-06-13 09:01:21+00
3830	44	10	1547.88	TRY	27.86	completed	\N	2026-06-13 10:20:11+00
3831	35	32	33.67	EUR	0.67	completed	\N	2026-06-13 11:00:29+00
3832	507	13	29579.05	TRY	443.69	completed	\N	2026-06-13 13:05:44+00
3833	580	4	33.97	GBP	0.41	completed	\N	2026-06-13 13:32:31+00
3834	263	42	13.89	EUR	0.31	completed	\N	2026-06-13 14:08:54+00
3835	386	52	115.99	USD	2.90	completed	\N	2026-06-13 15:55:15+00
3836	570	6	1174.50	TRY	21.14	completed	\N	2026-06-13 16:01:27+00
3837	271	1	52.06	GBP	0.62	completed	\N	2026-06-13 17:53:59+00
3838	304	38	42.55	USD	0.34	completed	\N	2026-06-14 00:56:18+00
3839	196	32	45.28	GBP	0.91	completed	\N	2026-06-14 14:29:16+00
3840	16	7	33.12	USD	0.60	completed	\N	2026-06-14 21:02:54+00
3841	470	41	19.04	USD	0.42	completed	\N	2026-06-14 21:47:19+00
3842	397	2	77.47	USD	0.93	completed	\N	2026-06-14 22:08:46+00
3843	524	6	20.44	EUR	0.37	completed	\N	2026-06-14 23:51:01+00
3844	64	6	922.58	TRY	16.61	completed	\N	2026-06-15 01:29:28+00
3845	82	18	555.40	EUR	11.11	completed	\N	2026-06-15 04:07:06+00
3846	110	30	103.96	EUR	1.66	completed	\N	2026-06-15 04:25:21+00
3847	402	56	1038.85	TRY	15.58	completed	\N	2026-06-15 04:44:54+00
3848	516	22	79.70	USD	0.80	completed	\N	2026-06-15 06:22:18+00
3849	333	8	39.69	EUR	0.71	completed	\N	2026-06-15 09:37:58+00
3850	393	16	404.19	EUR	8.08	completed	\N	2026-06-15 10:36:33+00
3851	346	2	1480.22	TRY	17.76	completed	\N	2026-06-15 10:39:51+00
3852	116	1	64.92	USD	0.78	completed	\N	2026-06-15 14:27:53+00
3853	507	26	5864.84	TRY	93.84	completed	\N	2026-06-15 17:30:02+00
3854	584	35	190.61	EUR	3.81	completed	\N	2026-06-15 19:37:21+00
3855	395	6	17.19	GBP	0.31	completed	\N	2026-06-15 20:03:36+00
3856	10	41	506.32	TRY	11.14	completed	\N	2026-06-15 21:32:09+00
3857	79	23	39.77	EUR	0.40	completed	\N	2026-06-15 22:26:02+00
3858	286	11	377.40	USD	5.66	completed	\N	2026-06-15 23:19:14+00
3859	1	1	709.85	TRY	8.52	completed	\N	2026-06-16 00:23:01+00
3860	408	1	66.88	USD	0.80	completed	\N	2026-06-16 03:46:00+00
3861	422	46	48.22	USD	0.58	completed	\N	2026-06-16 04:26:57+00
3862	399	58	12.63	EUR	0.19	completed	\N	2026-06-16 06:14:54+00
3863	192	53	78.95	EUR	1.97	completed	\N	2026-06-16 08:55:11+00
3864	510	1	68.06	USD	0.82	completed	\N	2026-06-16 10:01:24+00
3865	533	13	465.37	GBP	0.00	failed	fraud_suspected	2026-06-16 12:08:03+00
3866	516	12	368.97	USD	5.53	completed	\N	2026-06-16 12:44:01+00
3867	320	2	120.41	USD	1.44	completed	\N	2026-06-16 18:48:52+00
3868	361	16	142.46	GBP	2.85	completed	\N	2026-06-16 21:32:12+00
3869	543	6	30.70	USD	0.55	completed	\N	2026-06-17 03:01:38+00
3870	434	2	2937.23	TRY	35.25	completed	\N	2026-06-17 04:53:17+00
3871	76	43	533.74	TRY	11.74	completed	\N	2026-06-17 05:30:44+00
3872	319	57	17.02	EUR	0.26	completed	\N	2026-06-17 06:40:57+00
3873	1	18	10606.25	TRY	212.13	completed	\N	2026-06-17 09:18:47+00
3874	470	9	34.26	USD	0.62	completed	\N	2026-06-17 12:37:35+00
3875	163	1	873.58	TRY	10.48	completed	\N	2026-06-17 16:32:02+00
3876	472	24	67.59	EUR	0.68	completed	\N	2026-06-17 16:43:05+00
3877	311	4	69.48	USD	0.00	refunded	\N	2026-06-17 16:48:45+00
3878	268	1	46.18	USD	0.55	completed	\N	2026-06-17 20:31:54+00
3879	157	17	378.18	EUR	7.56	completed	\N	2026-06-17 21:12:25+00
3880	498	1	29.39	USD	0.35	completed	\N	2026-06-18 00:06:16+00
3881	98	56	16.08	USD	0.24	completed	\N	2026-06-18 02:20:47+00
3882	24	7	1031.45	TRY	18.57	completed	\N	2026-06-18 04:53:34+00
3883	236	56	7.89	EUR	0.12	completed	\N	2026-06-18 08:09:45+00
3884	418	13	341.10	USD	5.12	completed	\N	2026-06-18 14:01:05+00
3885	191	53	160.93	USD	0.00	refunded	\N	2026-06-18 16:23:46+00
3886	39	31	74.30	USD	0.00	refunded	\N	2026-06-18 18:14:41+00
3887	533	11	443.05	GBP	6.65	completed	\N	2026-06-18 18:46:02+00
3888	188	18	284.43	EUR	5.69	completed	\N	2026-06-19 03:24:12+00
3889	279	46	111.77	USD	1.34	completed	\N	2026-06-19 05:08:58+00
3890	18	44	767.36	TRY	16.88	completed	\N	2026-06-19 07:39:36+00
3891	174	56	9.43	USD	0.14	completed	\N	2026-06-19 08:59:41+00
3892	376	1	42.90	GBP	0.51	completed	\N	2026-06-19 11:12:12+00
3893	293	7	17.19	EUR	0.31	completed	\N	2026-06-19 13:17:24+00
3894	473	37	171.74	USD	1.37	completed	\N	2026-06-19 14:11:54+00
3895	582	56	446.20	TRY	6.69	completed	\N	2026-06-19 17:45:19+00
3896	137	57	7.97	EUR	0.12	completed	\N	2026-06-19 18:44:17+00
3897	139	58	34.25	GBP	0.51	completed	\N	2026-06-20 03:15:22+00
3898	579	5	1122.00	TRY	13.46	completed	\N	2026-06-20 04:30:22+00
3899	418	32	203.32	USD	4.07	completed	\N	2026-06-20 06:34:34+00
3900	190	7	1386.07	TRY	0.00	refunded	\N	2026-06-20 08:12:57+00
3901	396	42	5.20	GBP	0.11	completed	\N	2026-06-20 10:28:26+00
3902	310	1	50.82	EUR	0.61	completed	\N	2026-06-20 10:50:01+00
3903	150	6	1453.30	TRY	26.16	completed	\N	2026-06-20 14:39:51+00
3904	507	6	1782.06	TRY	32.08	completed	\N	2026-06-20 15:08:22+00
3905	508	31	1505.36	TRY	30.11	completed	\N	2026-06-20 19:56:43+00
3906	105	9	19.74	EUR	0.36	completed	\N	2026-06-20 20:12:21+00
3907	558	7	38.36	GBP	0.69	completed	\N	2026-06-20 22:30:26+00
3908	210	1	49.19	USD	0.59	completed	\N	2026-06-21 01:48:50+00
3909	376	56	8.63	GBP	0.13	completed	\N	2026-06-21 02:12:12+00
3910	481	21	41.46	USD	0.41	completed	\N	2026-06-21 07:09:02+00
3911	141	56	31.52	USD	0.47	completed	\N	2026-06-21 07:35:41+00
3912	131	37	60.50	EUR	0.48	completed	\N	2026-06-21 09:28:36+00
3913	206	31	119.37	USD	2.39	completed	\N	2026-06-21 11:18:39+00
3914	385	1	40.49	EUR	0.49	completed	\N	2026-06-21 11:28:29+00
3915	72	21	60.07	EUR	0.60	completed	\N	2026-06-21 12:39:07+00
3916	494	46	92.48	USD	1.11	completed	\N	2026-06-21 14:19:23+00
3917	199	26	367.14	GBP	5.87	completed	\N	2026-06-21 14:36:51+00
3918	320	21	101.60	USD	1.02	completed	\N	2026-06-21 15:21:50+00
3919	328	60	10.34	EUR	0.16	completed	\N	2026-06-21 16:16:01+00
3920	435	43	29.52	USD	0.65	completed	\N	2026-06-21 16:28:22+00
3921	163	7	1233.82	TRY	22.21	completed	\N	2026-06-21 20:38:42+00
3922	10	22	2201.43	TRY	22.01	completed	\N	2026-06-22 03:09:46+00
3923	537	51	80.63	EUR	2.02	completed	\N	2026-06-22 05:19:52+00
3924	15	27	301.77	USD	4.83	completed	\N	2026-06-22 05:21:18+00
3925	86	36	61.40	GBP	0.49	completed	\N	2026-06-22 08:11:17+00
3926	161	17	290.63	EUR	5.81	completed	\N	2026-06-22 08:24:12+00
3927	230	22	48.00	EUR	0.48	completed	\N	2026-06-22 10:42:44+00
3928	25	38	311.64	USD	0.00	failed	insufficient_funds	2026-06-22 12:49:37+00
3929	23	2	33.75	USD	0.41	completed	\N	2026-06-22 14:03:00+00
3930	311	4	88.08	USD	1.06	completed	\N	2026-06-22 14:49:18+00
3931	26	53	89.09	USD	2.23	completed	\N	2026-06-22 21:43:32+00
3932	422	26	702.47	USD	11.24	completed	\N	2026-06-22 22:05:10+00
3933	486	37	65.50	USD	0.52	completed	\N	2026-06-22 22:16:56+00
3934	114	56	33.63	EUR	0.50	completed	\N	2026-06-23 05:52:34+00
3935	285	38	96.88	GBP	0.78	completed	\N	2026-06-23 18:38:40+00
3936	242	2	36.97	USD	0.44	completed	\N	2026-06-24 04:11:21+00
3937	244	1	49.06	USD	0.59	completed	\N	2026-06-24 05:26:13+00
3938	534	21	1361.33	TRY	13.61	completed	\N	2026-06-24 06:25:13+00
3939	216	4	38.50	GBP	0.46	completed	\N	2026-06-24 07:07:49+00
3940	170	39	87.05	USD	0.70	completed	\N	2026-06-24 12:41:02+00
3941	90	47	161.17	USD	0.00	refunded	\N	2026-06-24 14:26:24+00
3942	181	17	79.33	GBP	1.59	completed	\N	2026-06-24 14:29:44+00
3943	226	31	4094.71	TRY	0.00	refunded	\N	2026-06-24 15:03:42+00
3944	335	25	21.81	EUR	0.22	completed	\N	2026-06-24 15:21:48+00
3945	554	7	978.43	TRY	17.61	completed	\N	2026-06-24 16:53:25+00
3946	421	32	74.86	USD	1.50	completed	\N	2026-06-24 21:15:57+00
3947	447	43	759.65	TRY	16.71	completed	\N	2026-06-24 21:20:20+00
3948	516	6	31.23	USD	0.56	completed	\N	2026-06-24 23:52:28+00
3949	213	26	18645.31	TRY	298.32	completed	\N	2026-06-25 00:49:41+00
3950	583	42	10.28	USD	0.23	completed	\N	2026-06-25 01:07:03+00
3951	555	6	23.22	USD	0.42	completed	\N	2026-06-25 05:09:50+00
3952	382	1	27.09	GBP	0.33	completed	\N	2026-06-25 09:29:24+00
3953	13	2	137.53	USD	1.65	completed	\N	2026-06-25 10:36:47+00
3954	473	38	88.64	USD	0.71	completed	\N	2026-06-25 11:32:59+00
3955	414	6	27.42	EUR	0.49	completed	\N	2026-06-25 17:21:39+00
3956	187	42	11.25	USD	0.25	completed	\N	2026-06-25 19:49:34+00
3957	517	5	77.48	USD	0.93	completed	\N	2026-06-25 23:07:38+00
3958	175	6	35.24	USD	0.63	completed	\N	2026-06-26 02:13:43+00
3959	440	38	150.80	EUR	1.21	completed	\N	2026-06-26 03:39:26+00
3960	523	51	469.78	EUR	11.74	completed	\N	2026-06-26 04:39:25+00
3961	323	56	24.67	EUR	0.37	completed	\N	2026-06-26 11:05:22+00
3962	366	36	103.40	USD	0.83	completed	\N	2026-06-26 14:27:59+00
3963	202	58	7.24	EUR	0.11	completed	\N	2026-06-26 17:28:28+00
3964	327	16	9525.34	TRY	190.51	completed	\N	2026-06-26 19:52:17+00
3965	119	1	66.10	EUR	0.79	completed	\N	2026-06-27 00:26:50+00
3966	410	16	479.64	GBP	9.59	completed	\N	2026-06-27 00:52:56+00
3967	192	18	488.21	EUR	9.76	completed	\N	2026-06-27 01:26:05+00
3968	7	2	713.37	TRY	8.56	completed	\N	2026-06-27 02:51:41+00
3969	236	36	162.90	EUR	1.30	completed	\N	2026-06-27 09:09:29+00
3970	22	36	74.47	EUR	0.60	completed	\N	2026-06-27 12:21:28+00
3971	434	2	579.44	TRY	6.95	completed	\N	2026-06-27 17:10:32+00
3972	439	4	17.31	USD	0.21	completed	\N	2026-06-27 18:37:45+00
3973	289	2	9.73	GBP	0.12	completed	\N	2026-06-27 19:54:18+00
3974	319	1	42.48	EUR	0.51	completed	\N	2026-06-27 23:11:54+00
3975	176	9	2711.79	TRY	48.81	completed	\N	2026-06-28 00:20:19+00
3976	578	26	89.07	EUR	1.43	completed	\N	2026-06-28 05:37:15+00
3977	58	4	33.35	GBP	0.40	completed	\N	2026-06-28 05:57:15+00
3978	570	10	2597.20	TRY	46.75	completed	\N	2026-06-28 06:33:43+00
3979	550	11	976.84	EUR	14.65	completed	\N	2026-06-28 07:22:13+00
3980	414	6	15.72	EUR	0.28	completed	\N	2026-06-28 08:04:56+00
3981	497	56	13.05	EUR	0.20	completed	\N	2026-06-28 08:51:25+00
3982	560	5	52.28	USD	0.63	completed	\N	2026-06-28 08:58:48+00
3983	73	29	15294.97	TRY	244.72	completed	\N	2026-06-28 10:36:38+00
3984	579	29	23047.40	TRY	368.76	completed	\N	2026-06-28 11:30:07+00
3985	466	10	25.92	EUR	0.47	completed	\N	2026-06-28 11:31:47+00
3986	272	41	15.76	USD	0.35	completed	\N	2026-06-28 17:52:56+00
3987	104	4	34.97	USD	0.42	completed	\N	2026-06-29 00:55:00+00
3988	536	2	19.49	USD	0.23	completed	\N	2026-06-29 07:22:44+00
3989	401	24	43.11	EUR	0.43	completed	\N	2026-06-29 10:18:15+00
3990	539	1	91.06	EUR	1.09	completed	\N	2026-06-29 13:54:32+00
3991	387	37	104.14	GBP	0.83	completed	\N	2026-06-29 18:50:25+00
3992	105	22	38.21	EUR	0.38	completed	\N	2026-06-29 21:06:37+00
3993	338	57	7.21	EUR	0.11	completed	\N	2026-06-29 22:53:22+00
3994	289	38	56.69	GBP	0.45	completed	\N	2026-06-30 04:30:33+00
3995	285	23	39.21	GBP	0.39	completed	\N	2026-06-30 05:58:08+00
3996	193	21	1120.89	TRY	11.21	completed	\N	2026-06-30 07:21:12+00
3997	181	29	126.76	GBP	2.03	completed	\N	2026-06-30 11:55:32+00
3998	154	47	76.11	USD	0.91	completed	\N	2026-06-30 16:10:25+00
3999	375	16	1089.76	USD	21.80	completed	\N	2026-06-30 21:59:24+00
4000	85	33	2505.30	TRY	50.11	completed	\N	2026-06-30 22:39:51+00
\.

COPY finance.fx_rates (rate_date, currency, rate_to_usd) FROM stdin;
2025-01-01	USD	1.000000
2025-01-01	EUR	1.035000
2025-01-01	GBP	1.240000
2025-01-01	TRY	0.028250
2025-01-02	USD	1.000000
2025-01-02	EUR	1.037233
2025-01-02	GBP	1.235542
2025-01-02	TRY	0.028337
2025-01-03	USD	1.000000
2025-01-03	EUR	1.037149
2025-01-03	GBP	1.233696
2025-01-03	TRY	0.028387
2025-01-04	USD	1.000000
2025-01-04	EUR	1.039580
2025-01-04	GBP	1.236392
2025-01-04	TRY	0.028475
2025-01-05	USD	1.000000
2025-01-05	EUR	1.035911
2025-01-05	GBP	1.232901
2025-01-05	TRY	0.028458
2025-01-06	USD	1.000000
2025-01-06	EUR	1.032854
2025-01-06	GBP	1.229885
2025-01-06	TRY	0.028663
2025-01-07	USD	1.000000
2025-01-07	EUR	1.028876
2025-01-07	GBP	1.233402
2025-01-07	TRY	0.028604
2025-01-08	USD	1.000000
2025-01-08	EUR	1.035096
2025-01-08	GBP	1.231434
2025-01-08	TRY	0.028707
2025-01-09	USD	1.000000
2025-01-09	EUR	1.040174
2025-01-09	GBP	1.229220
2025-01-09	TRY	0.028647
2025-01-10	USD	1.000000
2025-01-10	EUR	1.039007
2025-01-10	GBP	1.230601
2025-01-10	TRY	0.028732
2025-01-11	USD	1.000000
2025-01-11	EUR	1.040214
2025-01-11	GBP	1.234133
2025-01-11	TRY	0.028608
2025-01-12	USD	1.000000
2025-01-12	EUR	1.040403
2025-01-12	GBP	1.239322
2025-01-12	TRY	0.028648
2025-01-13	USD	1.000000
2025-01-13	EUR	1.034999
2025-01-13	GBP	1.242541
2025-01-13	TRY	0.028607
2025-01-14	USD	1.000000
2025-01-14	EUR	1.034684
2025-01-14	GBP	1.247171
2025-01-14	TRY	0.028660
2025-01-15	USD	1.000000
2025-01-15	EUR	1.040312
2025-01-15	GBP	1.248790
2025-01-15	TRY	0.028624
2025-01-16	USD	1.000000
2025-01-16	EUR	1.036731
2025-01-16	GBP	1.246955
2025-01-16	TRY	0.028572
2025-01-17	USD	1.000000
2025-01-17	EUR	1.032855
2025-01-17	GBP	1.242683
2025-01-17	TRY	0.028474
2025-01-18	USD	1.000000
2025-01-18	EUR	1.031707
2025-01-18	GBP	1.241081
2025-01-18	TRY	0.028490
2025-01-19	USD	1.000000
2025-01-19	EUR	1.031087
2025-01-19	GBP	1.244329
2025-01-19	TRY	0.028555
2025-01-20	USD	1.000000
2025-01-20	EUR	1.032743
2025-01-20	GBP	1.240372
2025-01-20	TRY	0.028664
2025-01-21	USD	1.000000
2025-01-21	EUR	1.025989
2025-01-21	GBP	1.242500
2025-01-21	TRY	0.028713
2025-01-22	USD	1.000000
2025-01-22	EUR	1.017971
2025-01-22	GBP	1.240640
2025-01-22	TRY	0.028746
2025-01-23	USD	1.000000
2025-01-23	EUR	1.014325
2025-01-23	GBP	1.226606
2025-01-23	TRY	0.028834
2025-01-24	USD	1.000000
2025-01-24	EUR	1.020893
2025-01-24	GBP	1.227701
2025-01-24	TRY	0.028781
2025-01-25	USD	1.000000
2025-01-25	EUR	1.028045
2025-01-25	GBP	1.221788
2025-01-25	TRY	0.028873
2025-01-26	USD	1.000000
2025-01-26	EUR	1.024980
2025-01-26	GBP	1.225825
2025-01-26	TRY	0.028790
2025-01-27	USD	1.000000
2025-01-27	EUR	1.018444
2025-01-27	GBP	1.228475
2025-01-27	TRY	0.028750
2025-01-28	USD	1.000000
2025-01-28	EUR	1.019376
2025-01-28	GBP	1.227616
2025-01-28	TRY	0.028900
2025-01-29	USD	1.000000
2025-01-29	EUR	1.018399
2025-01-29	GBP	1.227409
2025-01-29	TRY	0.028938
2025-01-30	USD	1.000000
2025-01-30	EUR	1.015484
2025-01-30	GBP	1.226265
2025-01-30	TRY	0.028964
2025-01-31	USD	1.000000
2025-01-31	EUR	1.014366
2025-01-31	GBP	1.220912
2025-01-31	TRY	0.028863
2025-02-01	USD	1.000000
2025-02-01	EUR	1.012494
2025-02-01	GBP	1.223617
2025-02-01	TRY	0.028844
2025-02-02	USD	1.000000
2025-02-02	EUR	1.007976
2025-02-02	GBP	1.217300
2025-02-02	TRY	0.028884
2025-02-03	USD	1.000000
2025-02-03	EUR	1.010344
2025-02-03	GBP	1.218759
2025-02-03	TRY	0.028785
2025-02-04	USD	1.000000
2025-02-04	EUR	1.011374
2025-02-04	GBP	1.217804
2025-02-04	TRY	0.028760
2025-02-05	USD	1.000000
2025-02-05	EUR	1.015930
2025-02-05	GBP	1.218002
2025-02-05	TRY	0.028789
2025-02-06	USD	1.000000
2025-02-06	EUR	1.017892
2025-02-06	GBP	1.220840
2025-02-06	TRY	0.028811
2025-02-07	USD	1.000000
2025-02-07	EUR	1.018006
2025-02-07	GBP	1.217456
2025-02-07	TRY	0.028913
2025-02-08	USD	1.000000
2025-02-08	EUR	1.017548
2025-02-08	GBP	1.216705
2025-02-08	TRY	0.028747
2025-02-09	USD	1.000000
2025-02-09	EUR	1.020370
2025-02-09	GBP	1.215672
2025-02-09	TRY	0.028806
2025-02-10	USD	1.000000
2025-02-10	EUR	1.016811
2025-02-10	GBP	1.218181
2025-02-10	TRY	0.028725
2025-02-11	USD	1.000000
2025-02-11	EUR	1.010612
2025-02-11	GBP	1.211388
2025-02-11	TRY	0.028824
2025-02-12	USD	1.000000
2025-02-12	EUR	1.012050
2025-02-12	GBP	1.208759
2025-02-12	TRY	0.028901
2025-02-13	USD	1.000000
2025-02-13	EUR	1.015165
2025-02-13	GBP	1.212027
2025-02-13	TRY	0.028847
2025-02-14	USD	1.000000
2025-02-14	EUR	1.017995
2025-02-14	GBP	1.216758
2025-02-14	TRY	0.028917
2025-02-15	USD	1.000000
2025-02-15	EUR	1.021479
2025-02-15	GBP	1.216074
2025-02-15	TRY	0.028926
2025-02-16	USD	1.000000
2025-02-16	EUR	1.020242
2025-02-16	GBP	1.218047
2025-02-16	TRY	0.028740
2025-02-17	USD	1.000000
2025-02-17	EUR	1.024619
2025-02-17	GBP	1.222738
2025-02-17	TRY	0.028619
2025-02-18	USD	1.000000
2025-02-18	EUR	1.021544
2025-02-18	GBP	1.215226
2025-02-18	TRY	0.028625
2025-02-19	USD	1.000000
2025-02-19	EUR	1.023115
2025-02-19	GBP	1.217642
2025-02-19	TRY	0.028551
2025-02-20	USD	1.000000
2025-02-20	EUR	1.025033
2025-02-20	GBP	1.216638
2025-02-20	TRY	0.028586
2025-02-21	USD	1.000000
2025-02-21	EUR	1.030111
2025-02-21	GBP	1.211110
2025-02-21	TRY	0.028552
2025-02-22	USD	1.000000
2025-02-22	EUR	1.027318
2025-02-22	GBP	1.211049
2025-02-22	TRY	0.028409
2025-02-23	USD	1.000000
2025-02-23	EUR	1.023572
2025-02-23	GBP	1.211702
2025-02-23	TRY	0.028516
2025-02-24	USD	1.000000
2025-02-24	EUR	1.025705
2025-02-24	GBP	1.211213
2025-02-24	TRY	0.028517
2025-02-25	USD	1.000000
2025-02-25	EUR	1.015079
2025-02-25	GBP	1.206362
2025-02-25	TRY	0.028631
2025-02-26	USD	1.000000
2025-02-26	EUR	1.017298
2025-02-26	GBP	1.207874
2025-02-26	TRY	0.028474
2025-02-27	USD	1.000000
2025-02-27	EUR	1.019456
2025-02-27	GBP	1.200525
2025-02-27	TRY	0.028512
2025-02-28	USD	1.000000
2025-02-28	EUR	1.024234
2025-02-28	GBP	1.202534
2025-02-28	TRY	0.028456
2025-03-01	USD	1.000000
2025-03-01	EUR	1.024817
2025-03-01	GBP	1.205088
2025-03-01	TRY	0.028349
2025-03-02	USD	1.000000
2025-03-02	EUR	1.026494
2025-03-02	GBP	1.194535
2025-03-02	TRY	0.028476
2025-03-03	USD	1.000000
2025-03-03	EUR	1.017730
2025-03-03	GBP	1.198463
2025-03-03	TRY	0.028451
2025-03-04	USD	1.000000
2025-03-04	EUR	1.017914
2025-03-04	GBP	1.189495
2025-03-04	TRY	0.028410
2025-03-05	USD	1.000000
2025-03-05	EUR	1.019974
2025-03-05	GBP	1.197646
2025-03-05	TRY	0.028449
2025-03-06	USD	1.000000
2025-03-06	EUR	1.017437
2025-03-06	GBP	1.193667
2025-03-06	TRY	0.028397
2025-03-07	USD	1.000000
2025-03-07	EUR	1.020038
2025-03-07	GBP	1.188756
2025-03-07	TRY	0.028333
2025-03-08	USD	1.000000
2025-03-08	EUR	1.013765
2025-03-08	GBP	1.188866
2025-03-08	TRY	0.028424
2025-03-09	USD	1.000000
2025-03-09	EUR	1.008725
2025-03-09	GBP	1.189002
2025-03-09	TRY	0.028515
2025-03-10	USD	1.000000
2025-03-10	EUR	1.014454
2025-03-10	GBP	1.190035
2025-03-10	TRY	0.028554
2025-03-11	USD	1.000000
2025-03-11	EUR	1.013529
2025-03-11	GBP	1.184267
2025-03-11	TRY	0.028445
2025-03-12	USD	1.000000
2025-03-12	EUR	1.009838
2025-03-12	GBP	1.184229
2025-03-12	TRY	0.028436
2025-03-13	USD	1.000000
2025-03-13	EUR	1.008318
2025-03-13	GBP	1.191352
2025-03-13	TRY	0.028378
2025-03-14	USD	1.000000
2025-03-14	EUR	1.000118
2025-03-14	GBP	1.190211
2025-03-14	TRY	0.028278
2025-03-15	USD	1.000000
2025-03-15	EUR	1.000451
2025-03-15	GBP	1.189866
2025-03-15	TRY	0.028379
2025-03-16	USD	1.000000
2025-03-16	EUR	0.993193
2025-03-16	GBP	1.190570
2025-03-16	TRY	0.028342
2025-03-17	USD	1.000000
2025-03-17	EUR	0.991513
2025-03-17	GBP	1.186096
2025-03-17	TRY	0.028249
2025-03-18	USD	1.000000
2025-03-18	EUR	1.003133
2025-03-18	GBP	1.190975
2025-03-18	TRY	0.028323
2025-03-19	USD	1.000000
2025-03-19	EUR	1.005363
2025-03-19	GBP	1.205893
2025-03-19	TRY	0.028385
2025-03-20	USD	1.000000
2025-03-20	EUR	1.006579
2025-03-20	GBP	1.208400
2025-03-20	TRY	0.028461
2025-03-21	USD	1.000000
2025-03-21	EUR	1.006785
2025-03-21	GBP	1.206604
2025-03-21	TRY	0.028585
2025-03-22	USD	1.000000
2025-03-22	EUR	1.007157
2025-03-22	GBP	1.202069
2025-03-22	TRY	0.028698
2025-03-23	USD	1.000000
2025-03-23	EUR	1.008477
2025-03-23	GBP	1.210130
2025-03-23	TRY	0.028784
2025-03-24	USD	1.000000
2025-03-24	EUR	1.006122
2025-03-24	GBP	1.200207
2025-03-24	TRY	0.028823
2025-03-25	USD	1.000000
2025-03-25	EUR	1.004089
2025-03-25	GBP	1.195129
2025-03-25	TRY	0.028950
2025-03-26	USD	1.000000
2025-03-26	EUR	1.009142
2025-03-26	GBP	1.197253
2025-03-26	TRY	0.028867
2025-03-27	USD	1.000000
2025-03-27	EUR	1.003425
2025-03-27	GBP	1.200554
2025-03-27	TRY	0.028959
2025-03-28	USD	1.000000
2025-03-28	EUR	1.002081
2025-03-28	GBP	1.194808
2025-03-28	TRY	0.029049
2025-03-29	USD	1.000000
2025-03-29	EUR	1.009219
2025-03-29	GBP	1.196387
2025-03-29	TRY	0.029234
2025-03-30	USD	1.000000
2025-03-30	EUR	1.008386
2025-03-30	GBP	1.196523
2025-03-30	TRY	0.029351
2025-03-31	USD	1.000000
2025-03-31	EUR	1.010506
2025-03-31	GBP	1.198118
2025-03-31	TRY	0.029261
2025-04-01	USD	1.000000
2025-04-01	EUR	1.009825
2025-04-01	GBP	1.202104
2025-04-01	TRY	0.029154
2025-04-02	USD	1.000000
2025-04-02	EUR	1.005496
2025-04-02	GBP	1.204485
2025-04-02	TRY	0.029134
2025-04-03	USD	1.000000
2025-04-03	EUR	1.004420
2025-04-03	GBP	1.214951
2025-04-03	TRY	0.029051
2025-04-04	USD	1.000000
2025-04-04	EUR	1.002812
2025-04-04	GBP	1.225649
2025-04-04	TRY	0.028970
2025-04-05	USD	1.000000
2025-04-05	EUR	0.994299
2025-04-05	GBP	1.226988
2025-04-05	TRY	0.028942
2025-04-06	USD	1.000000
2025-04-06	EUR	0.983266
2025-04-06	GBP	1.240535
2025-04-06	TRY	0.028834
2025-04-07	USD	1.000000
2025-04-07	EUR	0.983442
2025-04-07	GBP	1.242813
2025-04-07	TRY	0.028755
2025-04-08	USD	1.000000
2025-04-08	EUR	0.980038
2025-04-08	GBP	1.242190
2025-04-08	TRY	0.028604
2025-04-09	USD	1.000000
2025-04-09	EUR	0.976855
2025-04-09	GBP	1.237930
2025-04-09	TRY	0.028548
2025-04-10	USD	1.000000
2025-04-10	EUR	0.972553
2025-04-10	GBP	1.242854
2025-04-10	TRY	0.028611
2025-04-11	USD	1.000000
2025-04-11	EUR	0.969909
2025-04-11	GBP	1.238397
2025-04-11	TRY	0.028515
2025-04-12	USD	1.000000
2025-04-12	EUR	0.971977
2025-04-12	GBP	1.238461
2025-04-12	TRY	0.028469
2025-04-13	USD	1.000000
2025-04-13	EUR	0.972733
2025-04-13	GBP	1.237262
2025-04-13	TRY	0.028438
2025-04-14	USD	1.000000
2025-04-14	EUR	0.976906
2025-04-14	GBP	1.239141
2025-04-14	TRY	0.028381
2025-04-15	USD	1.000000
2025-04-15	EUR	0.975033
2025-04-15	GBP	1.232634
2025-04-15	TRY	0.028509
2025-04-16	USD	1.000000
2025-04-16	EUR	0.973781
2025-04-16	GBP	1.239301
2025-04-16	TRY	0.028296
2025-04-17	USD	1.000000
2025-04-17	EUR	0.972726
2025-04-17	GBP	1.239582
2025-04-17	TRY	0.028123
2025-04-18	USD	1.000000
2025-04-18	EUR	0.974924
2025-04-18	GBP	1.230243
2025-04-18	TRY	0.028167
2025-04-19	USD	1.000000
2025-04-19	EUR	0.981532
2025-04-19	GBP	1.224424
2025-04-19	TRY	0.028273
2025-04-20	USD	1.000000
2025-04-20	EUR	0.979578
2025-04-20	GBP	1.229473
2025-04-20	TRY	0.028416
2025-04-21	USD	1.000000
2025-04-21	EUR	0.982256
2025-04-21	GBP	1.228255
2025-04-21	TRY	0.028311
2025-04-22	USD	1.000000
2025-04-22	EUR	0.980067
2025-04-22	GBP	1.225722
2025-04-22	TRY	0.028431
2025-04-23	USD	1.000000
2025-04-23	EUR	0.977845
2025-04-23	GBP	1.220246
2025-04-23	TRY	0.028300
2025-04-24	USD	1.000000
2025-04-24	EUR	0.982083
2025-04-24	GBP	1.217322
2025-04-24	TRY	0.028307
2025-04-25	USD	1.000000
2025-04-25	EUR	0.983199
2025-04-25	GBP	1.217949
2025-04-25	TRY	0.028201
2025-04-26	USD	1.000000
2025-04-26	EUR	0.987267
2025-04-26	GBP	1.210896
2025-04-26	TRY	0.028194
2025-04-27	USD	1.000000
2025-04-27	EUR	0.984662
2025-04-27	GBP	1.213967
2025-04-27	TRY	0.028070
2025-04-28	USD	1.000000
2025-04-28	EUR	0.986756
2025-04-28	GBP	1.214178
2025-04-28	TRY	0.028164
2025-04-29	USD	1.000000
2025-04-29	EUR	0.990892
2025-04-29	GBP	1.216102
2025-04-29	TRY	0.028216
2025-04-30	USD	1.000000
2025-04-30	EUR	0.987351
2025-04-30	GBP	1.215501
2025-04-30	TRY	0.028188
2025-05-01	USD	1.000000
2025-05-01	EUR	0.983905
2025-05-01	GBP	1.216550
2025-05-01	TRY	0.028199
2025-05-02	USD	1.000000
2025-05-02	EUR	0.984873
2025-05-02	GBP	1.218720
2025-05-02	TRY	0.028331
2025-05-03	USD	1.000000
2025-05-03	EUR	0.985306
2025-05-03	GBP	1.211313
2025-05-03	TRY	0.028362
2025-05-04	USD	1.000000
2025-05-04	EUR	0.985651
2025-05-04	GBP	1.221174
2025-05-04	TRY	0.028395
2025-05-05	USD	1.000000
2025-05-05	EUR	0.986428
2025-05-05	GBP	1.216484
2025-05-05	TRY	0.028364
2025-05-06	USD	1.000000
2025-05-06	EUR	0.988282
2025-05-06	GBP	1.217155
2025-05-06	TRY	0.028297
2025-05-07	USD	1.000000
2025-05-07	EUR	0.991862
2025-05-07	GBP	1.220506
2025-05-07	TRY	0.028044
2025-05-08	USD	1.000000
2025-05-08	EUR	0.994721
2025-05-08	GBP	1.229358
2025-05-08	TRY	0.027937
2025-05-09	USD	1.000000
2025-05-09	EUR	1.004321
2025-05-09	GBP	1.234616
2025-05-09	TRY	0.027914
2025-05-10	USD	1.000000
2025-05-10	EUR	1.003564
2025-05-10	GBP	1.229818
2025-05-10	TRY	0.027804
2025-05-11	USD	1.000000
2025-05-11	EUR	1.004869
2025-05-11	GBP	1.224701
2025-05-11	TRY	0.027829
2025-05-12	USD	1.000000
2025-05-12	EUR	1.002542
2025-05-12	GBP	1.227007
2025-05-12	TRY	0.027828
2025-05-13	USD	1.000000
2025-05-13	EUR	0.998529
2025-05-13	GBP	1.221589
2025-05-13	TRY	0.027771
2025-05-14	USD	1.000000
2025-05-14	EUR	0.998075
2025-05-14	GBP	1.220341
2025-05-14	TRY	0.027692
2025-05-15	USD	1.000000
2025-05-15	EUR	1.003317
2025-05-15	GBP	1.221523
2025-05-15	TRY	0.027640
2025-05-16	USD	1.000000
2025-05-16	EUR	0.998821
2025-05-16	GBP	1.224904
2025-05-16	TRY	0.027463
2025-05-17	USD	1.000000
2025-05-17	EUR	1.006600
2025-05-17	GBP	1.222886
2025-05-17	TRY	0.027435
2025-05-18	USD	1.000000
2025-05-18	EUR	1.008232
2025-05-18	GBP	1.222340
2025-05-18	TRY	0.027502
2025-05-19	USD	1.000000
2025-05-19	EUR	1.009826
2025-05-19	GBP	1.214772
2025-05-19	TRY	0.027488
2025-05-20	USD	1.000000
2025-05-20	EUR	1.009573
2025-05-20	GBP	1.218220
2025-05-20	TRY	0.027554
2025-05-21	USD	1.000000
2025-05-21	EUR	1.012830
2025-05-21	GBP	1.225799
2025-05-21	TRY	0.027419
2025-05-22	USD	1.000000
2025-05-22	EUR	1.010787
2025-05-22	GBP	1.220093
2025-05-22	TRY	0.027426
2025-05-23	USD	1.000000
2025-05-23	EUR	1.010483
2025-05-23	GBP	1.213124
2025-05-23	TRY	0.027355
2025-05-24	USD	1.000000
2025-05-24	EUR	1.007263
2025-05-24	GBP	1.209085
2025-05-24	TRY	0.027319
2025-05-25	USD	1.000000
2025-05-25	EUR	1.008885
2025-05-25	GBP	1.211037
2025-05-25	TRY	0.027418
2025-05-26	USD	1.000000
2025-05-26	EUR	1.015905
2025-05-26	GBP	1.204739
2025-05-26	TRY	0.027461
2025-05-27	USD	1.000000
2025-05-27	EUR	1.019013
2025-05-27	GBP	1.211477
2025-05-27	TRY	0.027448
2025-05-28	USD	1.000000
2025-05-28	EUR	1.019427
2025-05-28	GBP	1.209453
2025-05-28	TRY	0.027227
2025-05-29	USD	1.000000
2025-05-29	EUR	1.023737
2025-05-29	GBP	1.208759
2025-05-29	TRY	0.027119
2025-05-30	USD	1.000000
2025-05-30	EUR	1.026908
2025-05-30	GBP	1.209065
2025-05-30	TRY	0.026942
2025-05-31	USD	1.000000
2025-05-31	EUR	1.024807
2025-05-31	GBP	1.208181
2025-05-31	TRY	0.026985
2025-06-01	USD	1.000000
2025-06-01	EUR	1.021001
2025-06-01	GBP	1.213326
2025-06-01	TRY	0.027058
2025-06-02	USD	1.000000
2025-06-02	EUR	1.027727
2025-06-02	GBP	1.211575
2025-06-02	TRY	0.027059
2025-06-03	USD	1.000000
2025-06-03	EUR	1.029056
2025-06-03	GBP	1.207353
2025-06-03	TRY	0.026915
2025-06-04	USD	1.000000
2025-06-04	EUR	1.025451
2025-06-04	GBP	1.207199
2025-06-04	TRY	0.027113
2025-06-05	USD	1.000000
2025-06-05	EUR	1.020484
2025-06-05	GBP	1.210128
2025-06-05	TRY	0.027069
2025-06-06	USD	1.000000
2025-06-06	EUR	1.024081
2025-06-06	GBP	1.210451
2025-06-06	TRY	0.027081
2025-06-07	USD	1.000000
2025-06-07	EUR	1.026632
2025-06-07	GBP	1.201647
2025-06-07	TRY	0.027076
2025-06-08	USD	1.000000
2025-06-08	EUR	1.024608
2025-06-08	GBP	1.197384
2025-06-08	TRY	0.026994
2025-06-09	USD	1.000000
2025-06-09	EUR	1.020199
2025-06-09	GBP	1.199014
2025-06-09	TRY	0.027033
2025-06-10	USD	1.000000
2025-06-10	EUR	1.024140
2025-06-10	GBP	1.201173
2025-06-10	TRY	0.027160
2025-06-11	USD	1.000000
2025-06-11	EUR	1.024559
2025-06-11	GBP	1.205183
2025-06-11	TRY	0.027240
2025-06-12	USD	1.000000
2025-06-12	EUR	1.017632
2025-06-12	GBP	1.202793
2025-06-12	TRY	0.027130
2025-06-13	USD	1.000000
2025-06-13	EUR	1.025606
2025-06-13	GBP	1.205927
2025-06-13	TRY	0.027159
2025-06-14	USD	1.000000
2025-06-14	EUR	1.030211
2025-06-14	GBP	1.206420
2025-06-14	TRY	0.027009
2025-06-15	USD	1.000000
2025-06-15	EUR	1.029951
2025-06-15	GBP	1.205771
2025-06-15	TRY	0.027131
2025-06-16	USD	1.000000
2025-06-16	EUR	1.033212
2025-06-16	GBP	1.202904
2025-06-16	TRY	0.027021
2025-06-17	USD	1.000000
2025-06-17	EUR	1.035982
2025-06-17	GBP	1.198983
2025-06-17	TRY	0.027078
2025-06-18	USD	1.000000
2025-06-18	EUR	1.034380
2025-06-18	GBP	1.199781
2025-06-18	TRY	0.027203
2025-06-19	USD	1.000000
2025-06-19	EUR	1.031140
2025-06-19	GBP	1.206801
2025-06-19	TRY	0.027195
2025-06-20	USD	1.000000
2025-06-20	EUR	1.038936
2025-06-20	GBP	1.212517
2025-06-20	TRY	0.027280
2025-06-21	USD	1.000000
2025-06-21	EUR	1.035401
2025-06-21	GBP	1.211746
2025-06-21	TRY	0.027269
2025-06-22	USD	1.000000
2025-06-22	EUR	1.034370
2025-06-22	GBP	1.212556
2025-06-22	TRY	0.027331
2025-06-23	USD	1.000000
2025-06-23	EUR	1.035464
2025-06-23	GBP	1.224211
2025-06-23	TRY	0.027288
2025-06-24	USD	1.000000
2025-06-24	EUR	1.035364
2025-06-24	GBP	1.222677
2025-06-24	TRY	0.027237
2025-06-25	USD	1.000000
2025-06-25	EUR	1.032966
2025-06-25	GBP	1.227486
2025-06-25	TRY	0.027206
2025-06-26	USD	1.000000
2025-06-26	EUR	1.033007
2025-06-26	GBP	1.228407
2025-06-26	TRY	0.027313
2025-06-27	USD	1.000000
2025-06-27	EUR	1.035566
2025-06-27	GBP	1.232330
2025-06-27	TRY	0.027263
2025-06-28	USD	1.000000
2025-06-28	EUR	1.036644
2025-06-28	GBP	1.236988
2025-06-28	TRY	0.027297
2025-06-29	USD	1.000000
2025-06-29	EUR	1.038335
2025-06-29	GBP	1.232017
2025-06-29	TRY	0.027261
2025-06-30	USD	1.000000
2025-06-30	EUR	1.041173
2025-06-30	GBP	1.234131
2025-06-30	TRY	0.027256
2025-07-01	USD	1.000000
2025-07-01	EUR	1.049378
2025-07-01	GBP	1.229372
2025-07-01	TRY	0.027176
2025-07-02	USD	1.000000
2025-07-02	EUR	1.049373
2025-07-02	GBP	1.222186
2025-07-02	TRY	0.027262
2025-07-03	USD	1.000000
2025-07-03	EUR	1.054415
2025-07-03	GBP	1.212066
2025-07-03	TRY	0.027343
2025-07-04	USD	1.000000
2025-07-04	EUR	1.052402
2025-07-04	GBP	1.206150
2025-07-04	TRY	0.027348
2025-07-05	USD	1.000000
2025-07-05	EUR	1.048685
2025-07-05	GBP	1.201995
2025-07-05	TRY	0.027422
2025-07-06	USD	1.000000
2025-07-06	EUR	1.048703
2025-07-06	GBP	1.204728
2025-07-06	TRY	0.027426
2025-07-07	USD	1.000000
2025-07-07	EUR	1.052875
2025-07-07	GBP	1.198169
2025-07-07	TRY	0.027362
2025-07-08	USD	1.000000
2025-07-08	EUR	1.055684
2025-07-08	GBP	1.197311
2025-07-08	TRY	0.027203
2025-07-09	USD	1.000000
2025-07-09	EUR	1.052726
2025-07-09	GBP	1.191195
2025-07-09	TRY	0.027134
2025-07-10	USD	1.000000
2025-07-10	EUR	1.050877
2025-07-10	GBP	1.194875
2025-07-10	TRY	0.027078
2025-07-11	USD	1.000000
2025-07-11	EUR	1.049062
2025-07-11	GBP	1.195249
2025-07-11	TRY	0.027208
2025-07-12	USD	1.000000
2025-07-12	EUR	1.051304
2025-07-12	GBP	1.188661
2025-07-12	TRY	0.027169
2025-07-13	USD	1.000000
2025-07-13	EUR	1.052400
2025-07-13	GBP	1.190327
2025-07-13	TRY	0.027076
2025-07-14	USD	1.000000
2025-07-14	EUR	1.046166
2025-07-14	GBP	1.193028
2025-07-14	TRY	0.026982
2025-07-15	USD	1.000000
2025-07-15	EUR	1.045224
2025-07-15	GBP	1.203286
2025-07-15	TRY	0.027019
2025-07-16	USD	1.000000
2025-07-16	EUR	1.047769
2025-07-16	GBP	1.205687
2025-07-16	TRY	0.026973
2025-07-17	USD	1.000000
2025-07-17	EUR	1.043411
2025-07-17	GBP	1.202728
2025-07-17	TRY	0.026901
2025-07-18	USD	1.000000
2025-07-18	EUR	1.047982
2025-07-18	GBP	1.201908
2025-07-18	TRY	0.026882
2025-07-19	USD	1.000000
2025-07-19	EUR	1.049160
2025-07-19	GBP	1.204249
2025-07-19	TRY	0.026859
2025-07-20	USD	1.000000
2025-07-20	EUR	1.054348
2025-07-20	GBP	1.210611
2025-07-20	TRY	0.026755
2025-07-21	USD	1.000000
2025-07-21	EUR	1.051750
2025-07-21	GBP	1.212363
2025-07-21	TRY	0.026825
2025-07-22	USD	1.000000
2025-07-22	EUR	1.053541
2025-07-22	GBP	1.210302
2025-07-22	TRY	0.026827
2025-07-23	USD	1.000000
2025-07-23	EUR	1.049498
2025-07-23	GBP	1.203087
2025-07-23	TRY	0.026791
2025-07-24	USD	1.000000
2025-07-24	EUR	1.052064
2025-07-24	GBP	1.203414
2025-07-24	TRY	0.026812
2025-07-25	USD	1.000000
2025-07-25	EUR	1.051905
2025-07-25	GBP	1.198286
2025-07-25	TRY	0.026803
2025-07-26	USD	1.000000
2025-07-26	EUR	1.041483
2025-07-26	GBP	1.194626
2025-07-26	TRY	0.026830
2025-07-27	USD	1.000000
2025-07-27	EUR	1.046436
2025-07-27	GBP	1.197300
2025-07-27	TRY	0.026831
2025-07-28	USD	1.000000
2025-07-28	EUR	1.045266
2025-07-28	GBP	1.198655
2025-07-28	TRY	0.026827
2025-07-29	USD	1.000000
2025-07-29	EUR	1.046563
2025-07-29	GBP	1.203746
2025-07-29	TRY	0.026895
2025-07-30	USD	1.000000
2025-07-30	EUR	1.048696
2025-07-30	GBP	1.210318
2025-07-30	TRY	0.026810
2025-07-31	USD	1.000000
2025-07-31	EUR	1.052406
2025-07-31	GBP	1.206353
2025-07-31	TRY	0.026847
2025-08-01	USD	1.000000
2025-08-01	EUR	1.044913
2025-08-01	GBP	1.205661
2025-08-01	TRY	0.026869
2025-08-02	USD	1.000000
2025-08-02	EUR	1.043769
2025-08-02	GBP	1.197831
2025-08-02	TRY	0.026946
2025-08-03	USD	1.000000
2025-08-03	EUR	1.038183
2025-08-03	GBP	1.194142
2025-08-03	TRY	0.026862
2025-08-04	USD	1.000000
2025-08-04	EUR	1.039400
2025-08-04	GBP	1.199389
2025-08-04	TRY	0.026894
2025-08-05	USD	1.000000
2025-08-05	EUR	1.032224
2025-08-05	GBP	1.199678
2025-08-05	TRY	0.026878
2025-08-06	USD	1.000000
2025-08-06	EUR	1.029793
2025-08-06	GBP	1.205583
2025-08-06	TRY	0.026886
2025-08-07	USD	1.000000
2025-08-07	EUR	1.025674
2025-08-07	GBP	1.208450
2025-08-07	TRY	0.026918
2025-08-08	USD	1.000000
2025-08-08	EUR	1.028371
2025-08-08	GBP	1.218332
2025-08-08	TRY	0.027012
2025-08-09	USD	1.000000
2025-08-09	EUR	1.030110
2025-08-09	GBP	1.211288
2025-08-09	TRY	0.027026
2025-08-10	USD	1.000000
2025-08-10	EUR	1.033459
2025-08-10	GBP	1.226979
2025-08-10	TRY	0.026987
2025-08-11	USD	1.000000
2025-08-11	EUR	1.029279
2025-08-11	GBP	1.226453
2025-08-11	TRY	0.027033
2025-08-12	USD	1.000000
2025-08-12	EUR	1.037693
2025-08-12	GBP	1.231631
2025-08-12	TRY	0.027071
2025-08-13	USD	1.000000
2025-08-13	EUR	1.033661
2025-08-13	GBP	1.238542
2025-08-13	TRY	0.027061
2025-08-14	USD	1.000000
2025-08-14	EUR	1.029015
2025-08-14	GBP	1.238274
2025-08-14	TRY	0.027090
2025-08-15	USD	1.000000
2025-08-15	EUR	1.029805
2025-08-15	GBP	1.237861
2025-08-15	TRY	0.027021
2025-08-16	USD	1.000000
2025-08-16	EUR	1.032771
2025-08-16	GBP	1.248960
2025-08-16	TRY	0.027000
2025-08-17	USD	1.000000
2025-08-17	EUR	1.024882
2025-08-17	GBP	1.252678
2025-08-17	TRY	0.027136
2025-08-18	USD	1.000000
2025-08-18	EUR	1.027872
2025-08-18	GBP	1.251026
2025-08-18	TRY	0.027123
2025-08-19	USD	1.000000
2025-08-19	EUR	1.038983
2025-08-19	GBP	1.254498
2025-08-19	TRY	0.027134
2025-08-20	USD	1.000000
2025-08-20	EUR	1.042218
2025-08-20	GBP	1.253023
2025-08-20	TRY	0.027160
2025-08-21	USD	1.000000
2025-08-21	EUR	1.033801
2025-08-21	GBP	1.258471
2025-08-21	TRY	0.026983
2025-08-22	USD	1.000000
2025-08-22	EUR	1.034665
2025-08-22	GBP	1.265228
2025-08-22	TRY	0.027005
2025-08-23	USD	1.000000
2025-08-23	EUR	1.030332
2025-08-23	GBP	1.265383
2025-08-23	TRY	0.026979
2025-08-24	USD	1.000000
2025-08-24	EUR	1.031607
2025-08-24	GBP	1.264091
2025-08-24	TRY	0.026852
2025-08-25	USD	1.000000
2025-08-25	EUR	1.034414
2025-08-25	GBP	1.258651
2025-08-25	TRY	0.026815
2025-08-26	USD	1.000000
2025-08-26	EUR	1.034271
2025-08-26	GBP	1.256814
2025-08-26	TRY	0.026834
2025-08-27	USD	1.000000
2025-08-27	EUR	1.035283
2025-08-27	GBP	1.250467
2025-08-27	TRY	0.026900
2025-08-28	USD	1.000000
2025-08-28	EUR	1.035455
2025-08-28	GBP	1.253106
2025-08-28	TRY	0.026735
2025-08-29	USD	1.000000
2025-08-29	EUR	1.035947
2025-08-29	GBP	1.256170
2025-08-29	TRY	0.026757
2025-08-30	USD	1.000000
2025-08-30	EUR	1.038603
2025-08-30	GBP	1.250626
2025-08-30	TRY	0.026781
2025-08-31	USD	1.000000
2025-08-31	EUR	1.046272
2025-08-31	GBP	1.251794
2025-08-31	TRY	0.026751
2025-09-01	USD	1.000000
2025-09-01	EUR	1.052999
2025-09-01	GBP	1.257214
2025-09-01	TRY	0.026770
2025-09-02	USD	1.000000
2025-09-02	EUR	1.051419
2025-09-02	GBP	1.258802
2025-09-02	TRY	0.026596
2025-09-03	USD	1.000000
2025-09-03	EUR	1.050236
2025-09-03	GBP	1.260159
2025-09-03	TRY	0.026792
2025-09-04	USD	1.000000
2025-09-04	EUR	1.045345
2025-09-04	GBP	1.257728
2025-09-04	TRY	0.026762
2025-09-05	USD	1.000000
2025-09-05	EUR	1.043014
2025-09-05	GBP	1.260350
2025-09-05	TRY	0.026723
2025-09-06	USD	1.000000
2025-09-06	EUR	1.041893
2025-09-06	GBP	1.267372
2025-09-06	TRY	0.026829
2025-09-07	USD	1.000000
2025-09-07	EUR	1.043942
2025-09-07	GBP	1.267904
2025-09-07	TRY	0.026822
2025-09-08	USD	1.000000
2025-09-08	EUR	1.041159
2025-09-08	GBP	1.274504
2025-09-08	TRY	0.026769
2025-09-09	USD	1.000000
2025-09-09	EUR	1.038413
2025-09-09	GBP	1.279796
2025-09-09	TRY	0.026871
2025-09-10	USD	1.000000
2025-09-10	EUR	1.041082
2025-09-10	GBP	1.283961
2025-09-10	TRY	0.026919
2025-09-11	USD	1.000000
2025-09-11	EUR	1.038733
2025-09-11	GBP	1.285510
2025-09-11	TRY	0.026927
2025-09-12	USD	1.000000
2025-09-12	EUR	1.041877
2025-09-12	GBP	1.298080
2025-09-12	TRY	0.026896
2025-09-13	USD	1.000000
2025-09-13	EUR	1.036985
2025-09-13	GBP	1.298045
2025-09-13	TRY	0.026897
2025-09-14	USD	1.000000
2025-09-14	EUR	1.036281
2025-09-14	GBP	1.302159
2025-09-14	TRY	0.026720
2025-09-15	USD	1.000000
2025-09-15	EUR	1.036962
2025-09-15	GBP	1.305047
2025-09-15	TRY	0.026817
2025-09-16	USD	1.000000
2025-09-16	EUR	1.035430
2025-09-16	GBP	1.303919
2025-09-16	TRY	0.026767
2025-09-17	USD	1.000000
2025-09-17	EUR	1.040946
2025-09-17	GBP	1.300014
2025-09-17	TRY	0.026785
2025-09-18	USD	1.000000
2025-09-18	EUR	1.042506
2025-09-18	GBP	1.301663
2025-09-18	TRY	0.026654
2025-09-19	USD	1.000000
2025-09-19	EUR	1.046175
2025-09-19	GBP	1.298215
2025-09-19	TRY	0.026729
2025-09-20	USD	1.000000
2025-09-20	EUR	1.048454
2025-09-20	GBP	1.299146
2025-09-20	TRY	0.026701
2025-09-21	USD	1.000000
2025-09-21	EUR	1.045466
2025-09-21	GBP	1.303526
2025-09-21	TRY	0.026617
2025-09-22	USD	1.000000
2025-09-22	EUR	1.039108
2025-09-22	GBP	1.291562
2025-09-22	TRY	0.026473
2025-09-23	USD	1.000000
2025-09-23	EUR	1.032744
2025-09-23	GBP	1.293945
2025-09-23	TRY	0.026635
2025-09-24	USD	1.000000
2025-09-24	EUR	1.036912
2025-09-24	GBP	1.288830
2025-09-24	TRY	0.026614
2025-09-25	USD	1.000000
2025-09-25	EUR	1.034454
2025-09-25	GBP	1.287275
2025-09-25	TRY	0.026631
2025-09-26	USD	1.000000
2025-09-26	EUR	1.036651
2025-09-26	GBP	1.283766
2025-09-26	TRY	0.026536
2025-09-27	USD	1.000000
2025-09-27	EUR	1.028790
2025-09-27	GBP	1.281635
2025-09-27	TRY	0.026529
2025-09-28	USD	1.000000
2025-09-28	EUR	1.021712
2025-09-28	GBP	1.281512
2025-09-28	TRY	0.026501
2025-09-29	USD	1.000000
2025-09-29	EUR	1.013301
2025-09-29	GBP	1.284970
2025-09-29	TRY	0.026453
2025-09-30	USD	1.000000
2025-09-30	EUR	1.010098
2025-09-30	GBP	1.287831
2025-09-30	TRY	0.026416
2025-10-01	USD	1.000000
2025-10-01	EUR	1.016536
2025-10-01	GBP	1.283888
2025-10-01	TRY	0.026329
2025-10-02	USD	1.000000
2025-10-02	EUR	1.015150
2025-10-02	GBP	1.288272
2025-10-02	TRY	0.026303
2025-10-03	USD	1.000000
2025-10-03	EUR	1.022639
2025-10-03	GBP	1.286844
2025-10-03	TRY	0.026410
2025-10-04	USD	1.000000
2025-10-04	EUR	1.027558
2025-10-04	GBP	1.287909
2025-10-04	TRY	0.026456
2025-10-05	USD	1.000000
2025-10-05	EUR	1.027780
2025-10-05	GBP	1.289721
2025-10-05	TRY	0.026434
2025-10-06	USD	1.000000
2025-10-06	EUR	1.035919
2025-10-06	GBP	1.293303
2025-10-06	TRY	0.026334
2025-10-07	USD	1.000000
2025-10-07	EUR	1.036706
2025-10-07	GBP	1.291675
2025-10-07	TRY	0.026293
2025-10-08	USD	1.000000
2025-10-08	EUR	1.036536
2025-10-08	GBP	1.294448
2025-10-08	TRY	0.026344
2025-10-09	USD	1.000000
2025-10-09	EUR	1.034184
2025-10-09	GBP	1.290194
2025-10-09	TRY	0.026243
2025-10-10	USD	1.000000
2025-10-10	EUR	1.034910
2025-10-10	GBP	1.289312
2025-10-10	TRY	0.026242
2025-10-11	USD	1.000000
2025-10-11	EUR	1.036737
2025-10-11	GBP	1.286890
2025-10-11	TRY	0.026117
2025-10-12	USD	1.000000
2025-10-12	EUR	1.042549
2025-10-12	GBP	1.289453
2025-10-12	TRY	0.026218
2025-10-13	USD	1.000000
2025-10-13	EUR	1.040046
2025-10-13	GBP	1.285029
2025-10-13	TRY	0.026096
2025-10-14	USD	1.000000
2025-10-14	EUR	1.038633
2025-10-14	GBP	1.280415
2025-10-14	TRY	0.026129
2025-10-15	USD	1.000000
2025-10-15	EUR	1.036349
2025-10-15	GBP	1.283150
2025-10-15	TRY	0.026126
2025-10-16	USD	1.000000
2025-10-16	EUR	1.041789
2025-10-16	GBP	1.287951
2025-10-16	TRY	0.026119
2025-10-17	USD	1.000000
2025-10-17	EUR	1.038250
2025-10-17	GBP	1.279439
2025-10-17	TRY	0.026039
2025-10-18	USD	1.000000
2025-10-18	EUR	1.039469
2025-10-18	GBP	1.282582
2025-10-18	TRY	0.026021
2025-10-19	USD	1.000000
2025-10-19	EUR	1.036540
2025-10-19	GBP	1.284115
2025-10-19	TRY	0.025987
2025-10-20	USD	1.000000
2025-10-20	EUR	1.039558
2025-10-20	GBP	1.286353
2025-10-20	TRY	0.025995
2025-10-21	USD	1.000000
2025-10-21	EUR	1.037593
2025-10-21	GBP	1.293211
2025-10-21	TRY	0.026030
2025-10-22	USD	1.000000
2025-10-22	EUR	1.033594
2025-10-22	GBP	1.297857
2025-10-22	TRY	0.026012
2025-10-23	USD	1.000000
2025-10-23	EUR	1.031767
2025-10-23	GBP	1.310750
2025-10-23	TRY	0.026031
2025-10-24	USD	1.000000
2025-10-24	EUR	1.025941
2025-10-24	GBP	1.311499
2025-10-24	TRY	0.026057
2025-10-25	USD	1.000000
2025-10-25	EUR	1.029269
2025-10-25	GBP	1.304118
2025-10-25	TRY	0.026078
2025-10-26	USD	1.000000
2025-10-26	EUR	1.031776
2025-10-26	GBP	1.311357
2025-10-26	TRY	0.025988
2025-10-27	USD	1.000000
2025-10-27	EUR	1.034460
2025-10-27	GBP	1.308616
2025-10-27	TRY	0.025955
2025-10-28	USD	1.000000
2025-10-28	EUR	1.039964
2025-10-28	GBP	1.305637
2025-10-28	TRY	0.025985
2025-10-29	USD	1.000000
2025-10-29	EUR	1.040390
2025-10-29	GBP	1.305538
2025-10-29	TRY	0.026111
2025-10-30	USD	1.000000
2025-10-30	EUR	1.046124
2025-10-30	GBP	1.294041
2025-10-30	TRY	0.026065
2025-10-31	USD	1.000000
2025-10-31	EUR	1.043441
2025-10-31	GBP	1.294263
2025-10-31	TRY	0.026058
2025-11-01	USD	1.000000
2025-11-01	EUR	1.053829
2025-11-01	GBP	1.298961
2025-11-01	TRY	0.026030
2025-11-02	USD	1.000000
2025-11-02	EUR	1.052214
2025-11-02	GBP	1.299007
2025-11-02	TRY	0.025938
2025-11-03	USD	1.000000
2025-11-03	EUR	1.063132
2025-11-03	GBP	1.291051
2025-11-03	TRY	0.025968
2025-11-04	USD	1.000000
2025-11-04	EUR	1.057315
2025-11-04	GBP	1.283860
2025-11-04	TRY	0.025954
2025-11-05	USD	1.000000
2025-11-05	EUR	1.062420
2025-11-05	GBP	1.269657
2025-11-05	TRY	0.025938
2025-11-06	USD	1.000000
2025-11-06	EUR	1.063028
2025-11-06	GBP	1.270582
2025-11-06	TRY	0.025775
2025-11-07	USD	1.000000
2025-11-07	EUR	1.056527
2025-11-07	GBP	1.271330
2025-11-07	TRY	0.025757
2025-11-08	USD	1.000000
2025-11-08	EUR	1.058050
2025-11-08	GBP	1.277279
2025-11-08	TRY	0.025643
2025-11-09	USD	1.000000
2025-11-09	EUR	1.060482
2025-11-09	GBP	1.268289
2025-11-09	TRY	0.025755
2025-11-10	USD	1.000000
2025-11-10	EUR	1.062592
2025-11-10	GBP	1.268469
2025-11-10	TRY	0.025774
2025-11-11	USD	1.000000
2025-11-11	EUR	1.064876
2025-11-11	GBP	1.260585
2025-11-11	TRY	0.025819
2025-11-12	USD	1.000000
2025-11-12	EUR	1.057002
2025-11-12	GBP	1.252102
2025-11-12	TRY	0.025727
2025-11-13	USD	1.000000
2025-11-13	EUR	1.054706
2025-11-13	GBP	1.256146
2025-11-13	TRY	0.025835
2025-11-14	USD	1.000000
2025-11-14	EUR	1.054982
2025-11-14	GBP	1.261834
2025-11-14	TRY	0.025910
2025-11-15	USD	1.000000
2025-11-15	EUR	1.055261
2025-11-15	GBP	1.251897
2025-11-15	TRY	0.026120
2025-11-16	USD	1.000000
2025-11-16	EUR	1.057014
2025-11-16	GBP	1.258778
2025-11-16	TRY	0.025961
2025-11-17	USD	1.000000
2025-11-17	EUR	1.054602
2025-11-17	GBP	1.251962
2025-11-17	TRY	0.025901
2025-11-18	USD	1.000000
2025-11-18	EUR	1.048932
2025-11-18	GBP	1.256717
2025-11-18	TRY	0.025875
2025-11-19	USD	1.000000
2025-11-19	EUR	1.054390
2025-11-19	GBP	1.247726
2025-11-19	TRY	0.025846
2025-11-20	USD	1.000000
2025-11-20	EUR	1.062116
2025-11-20	GBP	1.245754
2025-11-20	TRY	0.025805
2025-11-21	USD	1.000000
2025-11-21	EUR	1.065277
2025-11-21	GBP	1.248003
2025-11-21	TRY	0.025829
2025-11-22	USD	1.000000
2025-11-22	EUR	1.076996
2025-11-22	GBP	1.245266
2025-11-22	TRY	0.025920
2025-11-23	USD	1.000000
2025-11-23	EUR	1.076117
2025-11-23	GBP	1.248640
2025-11-23	TRY	0.025921
2025-11-24	USD	1.000000
2025-11-24	EUR	1.077123
2025-11-24	GBP	1.244177
2025-11-24	TRY	0.025966
2025-11-25	USD	1.000000
2025-11-25	EUR	1.075990
2025-11-25	GBP	1.245814
2025-11-25	TRY	0.025976
2025-11-26	USD	1.000000
2025-11-26	EUR	1.078011
2025-11-26	GBP	1.253863
2025-11-26	TRY	0.025855
2025-11-27	USD	1.000000
2025-11-27	EUR	1.085612
2025-11-27	GBP	1.253018
2025-11-27	TRY	0.025921
2025-11-28	USD	1.000000
2025-11-28	EUR	1.088014
2025-11-28	GBP	1.254559
2025-11-28	TRY	0.025891
2025-11-29	USD	1.000000
2025-11-29	EUR	1.090605
2025-11-29	GBP	1.254448
2025-11-29	TRY	0.025783
2025-11-30	USD	1.000000
2025-11-30	EUR	1.098696
2025-11-30	GBP	1.250381
2025-11-30	TRY	0.025797
2025-12-01	USD	1.000000
2025-12-01	EUR	1.098684
2025-12-01	GBP	1.243482
2025-12-01	TRY	0.025619
2025-12-02	USD	1.000000
2025-12-02	EUR	1.100036
2025-12-02	GBP	1.249763
2025-12-02	TRY	0.025585
2025-12-03	USD	1.000000
2025-12-03	EUR	1.098121
2025-12-03	GBP	1.246355
2025-12-03	TRY	0.025560
2025-12-04	USD	1.000000
2025-12-04	EUR	1.097422
2025-12-04	GBP	1.237054
2025-12-04	TRY	0.025575
2025-12-05	USD	1.000000
2025-12-05	EUR	1.088663
2025-12-05	GBP	1.239413
2025-12-05	TRY	0.025589
2025-12-06	USD	1.000000
2025-12-06	EUR	1.090236
2025-12-06	GBP	1.236058
2025-12-06	TRY	0.025685
2025-12-07	USD	1.000000
2025-12-07	EUR	1.097120
2025-12-07	GBP	1.243971
2025-12-07	TRY	0.025720
2025-12-08	USD	1.000000
2025-12-08	EUR	1.092968
2025-12-08	GBP	1.246096
2025-12-08	TRY	0.025580
2025-12-09	USD	1.000000
2025-12-09	EUR	1.101921
2025-12-09	GBP	1.254951
2025-12-09	TRY	0.025545
2025-12-10	USD	1.000000
2025-12-10	EUR	1.103111
2025-12-10	GBP	1.252956
2025-12-10	TRY	0.025496
2025-12-11	USD	1.000000
2025-12-11	EUR	1.099364
2025-12-11	GBP	1.260343
2025-12-11	TRY	0.025394
2025-12-12	USD	1.000000
2025-12-12	EUR	1.096223
2025-12-12	GBP	1.258515
2025-12-12	TRY	0.025486
2025-12-13	USD	1.000000
2025-12-13	EUR	1.095808
2025-12-13	GBP	1.254263
2025-12-13	TRY	0.025456
2025-12-14	USD	1.000000
2025-12-14	EUR	1.103098
2025-12-14	GBP	1.259198
2025-12-14	TRY	0.025499
2025-12-15	USD	1.000000
2025-12-15	EUR	1.102682
2025-12-15	GBP	1.248531
2025-12-15	TRY	0.025430
2025-12-16	USD	1.000000
2025-12-16	EUR	1.102402
2025-12-16	GBP	1.253802
2025-12-16	TRY	0.025587
2025-12-17	USD	1.000000
2025-12-17	EUR	1.107259
2025-12-17	GBP	1.256245
2025-12-17	TRY	0.025643
2025-12-18	USD	1.000000
2025-12-18	EUR	1.101943
2025-12-18	GBP	1.256132
2025-12-18	TRY	0.025739
2025-12-19	USD	1.000000
2025-12-19	EUR	1.101552
2025-12-19	GBP	1.250942
2025-12-19	TRY	0.025737
2025-12-20	USD	1.000000
2025-12-20	EUR	1.097752
2025-12-20	GBP	1.247826
2025-12-20	TRY	0.025703
2025-12-21	USD	1.000000
2025-12-21	EUR	1.099421
2025-12-21	GBP	1.252165
2025-12-21	TRY	0.025501
2025-12-22	USD	1.000000
2025-12-22	EUR	1.099066
2025-12-22	GBP	1.250633
2025-12-22	TRY	0.025535
2025-12-23	USD	1.000000
2025-12-23	EUR	1.100498
2025-12-23	GBP	1.252811
2025-12-23	TRY	0.025384
2025-12-24	USD	1.000000
2025-12-24	EUR	1.102550
2025-12-24	GBP	1.255454
2025-12-24	TRY	0.025273
2025-12-25	USD	1.000000
2025-12-25	EUR	1.099603
2025-12-25	GBP	1.248479
2025-12-25	TRY	0.025168
2025-12-26	USD	1.000000
2025-12-26	EUR	1.097243
2025-12-26	GBP	1.242167
2025-12-26	TRY	0.025043
2025-12-27	USD	1.000000
2025-12-27	EUR	1.109801
2025-12-27	GBP	1.241439
2025-12-27	TRY	0.025219
2025-12-28	USD	1.000000
2025-12-28	EUR	1.113639
2025-12-28	GBP	1.237119
2025-12-28	TRY	0.025190
2025-12-29	USD	1.000000
2025-12-29	EUR	1.118299
2025-12-29	GBP	1.242676
2025-12-29	TRY	0.025152
2025-12-30	USD	1.000000
2025-12-30	EUR	1.119505
2025-12-30	GBP	1.242885
2025-12-30	TRY	0.025237
2025-12-31	USD	1.000000
2025-12-31	EUR	1.124207
2025-12-31	GBP	1.249086
2025-12-31	TRY	0.025254
2026-01-01	USD	1.000000
2026-01-01	EUR	1.121994
2026-01-01	GBP	1.246223
2026-01-01	TRY	0.025279
2026-01-02	USD	1.000000
2026-01-02	EUR	1.121089
2026-01-02	GBP	1.250483
2026-01-02	TRY	0.025126
2026-01-03	USD	1.000000
2026-01-03	EUR	1.124378
2026-01-03	GBP	1.251911
2026-01-03	TRY	0.025021
2026-01-04	USD	1.000000
2026-01-04	EUR	1.123111
2026-01-04	GBP	1.247601
2026-01-04	TRY	0.024969
2026-01-05	USD	1.000000
2026-01-05	EUR	1.125075
2026-01-05	GBP	1.246776
2026-01-05	TRY	0.024926
2026-01-06	USD	1.000000
2026-01-06	EUR	1.128825
2026-01-06	GBP	1.245874
2026-01-06	TRY	0.024983
2026-01-07	USD	1.000000
2026-01-07	EUR	1.129965
2026-01-07	GBP	1.242857
2026-01-07	TRY	0.024970
2026-01-08	USD	1.000000
2026-01-08	EUR	1.124929
2026-01-08	GBP	1.235236
2026-01-08	TRY	0.025108
2026-01-09	USD	1.000000
2026-01-09	EUR	1.126424
2026-01-09	GBP	1.233852
2026-01-09	TRY	0.025085
2026-01-10	USD	1.000000
2026-01-10	EUR	1.118853
2026-01-10	GBP	1.231602
2026-01-10	TRY	0.025066
2026-01-11	USD	1.000000
2026-01-11	EUR	1.124158
2026-01-11	GBP	1.234547
2026-01-11	TRY	0.025087
2026-01-12	USD	1.000000
2026-01-12	EUR	1.130252
2026-01-12	GBP	1.230103
2026-01-12	TRY	0.024999
2026-01-13	USD	1.000000
2026-01-13	EUR	1.133016
2026-01-13	GBP	1.237999
2026-01-13	TRY	0.024991
2026-01-14	USD	1.000000
2026-01-14	EUR	1.140804
2026-01-14	GBP	1.241753
2026-01-14	TRY	0.025003
2026-01-15	USD	1.000000
2026-01-15	EUR	1.140099
2026-01-15	GBP	1.240099
2026-01-15	TRY	0.025073
2026-01-16	USD	1.000000
2026-01-16	EUR	1.140055
2026-01-16	GBP	1.237557
2026-01-16	TRY	0.025057
2026-01-17	USD	1.000000
2026-01-17	EUR	1.136387
2026-01-17	GBP	1.235614
2026-01-17	TRY	0.025098
2026-01-18	USD	1.000000
2026-01-18	EUR	1.140941
2026-01-18	GBP	1.232362
2026-01-18	TRY	0.025125
2026-01-19	USD	1.000000
2026-01-19	EUR	1.140336
2026-01-19	GBP	1.239271
2026-01-19	TRY	0.025077
2026-01-20	USD	1.000000
2026-01-20	EUR	1.141183
2026-01-20	GBP	1.248352
2026-01-20	TRY	0.025053
2026-01-21	USD	1.000000
2026-01-21	EUR	1.140627
2026-01-21	GBP	1.247486
2026-01-21	TRY	0.024966
2026-01-22	USD	1.000000
2026-01-22	EUR	1.142063
2026-01-22	GBP	1.252784
2026-01-22	TRY	0.025146
2026-01-23	USD	1.000000
2026-01-23	EUR	1.141808
2026-01-23	GBP	1.246883
2026-01-23	TRY	0.025181
2026-01-24	USD	1.000000
2026-01-24	EUR	1.144563
2026-01-24	GBP	1.253586
2026-01-24	TRY	0.025195
2026-01-25	USD	1.000000
2026-01-25	EUR	1.147998
2026-01-25	GBP	1.251870
2026-01-25	TRY	0.025132
2026-01-26	USD	1.000000
2026-01-26	EUR	1.151432
2026-01-26	GBP	1.244017
2026-01-26	TRY	0.025189
2026-01-27	USD	1.000000
2026-01-27	EUR	1.157261
2026-01-27	GBP	1.241209
2026-01-27	TRY	0.025298
2026-01-28	USD	1.000000
2026-01-28	EUR	1.155814
2026-01-28	GBP	1.245757
2026-01-28	TRY	0.025298
2026-01-29	USD	1.000000
2026-01-29	EUR	1.160004
2026-01-29	GBP	1.241981
2026-01-29	TRY	0.025253
2026-01-30	USD	1.000000
2026-01-30	EUR	1.161204
2026-01-30	GBP	1.247650
2026-01-30	TRY	0.025286
2026-01-31	USD	1.000000
2026-01-31	EUR	1.161846
2026-01-31	GBP	1.241731
2026-01-31	TRY	0.025348
2026-02-01	USD	1.000000
2026-02-01	EUR	1.160723
2026-02-01	GBP	1.243647
2026-02-01	TRY	0.025323
2026-02-02	USD	1.000000
2026-02-02	EUR	1.157141
2026-02-02	GBP	1.240999
2026-02-02	TRY	0.025386
2026-02-03	USD	1.000000
2026-02-03	EUR	1.157422
2026-02-03	GBP	1.241537
2026-02-03	TRY	0.025375
2026-02-04	USD	1.000000
2026-02-04	EUR	1.157742
2026-02-04	GBP	1.248337
2026-02-04	TRY	0.025346
2026-02-05	USD	1.000000
2026-02-05	EUR	1.154218
2026-02-05	GBP	1.236735
2026-02-05	TRY	0.025402
2026-02-06	USD	1.000000
2026-02-06	EUR	1.150675
2026-02-06	GBP	1.235705
2026-02-06	TRY	0.025519
2026-02-07	USD	1.000000
2026-02-07	EUR	1.149044
2026-02-07	GBP	1.236615
2026-02-07	TRY	0.025551
2026-02-08	USD	1.000000
2026-02-08	EUR	1.147378
2026-02-08	GBP	1.249682
2026-02-08	TRY	0.025564
2026-02-09	USD	1.000000
2026-02-09	EUR	1.146205
2026-02-09	GBP	1.255578
2026-02-09	TRY	0.025569
2026-02-10	USD	1.000000
2026-02-10	EUR	1.147773
2026-02-10	GBP	1.257213
2026-02-10	TRY	0.025534
2026-02-11	USD	1.000000
2026-02-11	EUR	1.147480
2026-02-11	GBP	1.257664
2026-02-11	TRY	0.025544
2026-02-12	USD	1.000000
2026-02-12	EUR	1.141076
2026-02-12	GBP	1.262861
2026-02-12	TRY	0.025545
2026-02-13	USD	1.000000
2026-02-13	EUR	1.144972
2026-02-13	GBP	1.269680
2026-02-13	TRY	0.025681
2026-02-14	USD	1.000000
2026-02-14	EUR	1.144175
2026-02-14	GBP	1.278778
2026-02-14	TRY	0.025659
2026-02-15	USD	1.000000
2026-02-15	EUR	1.148126
2026-02-15	GBP	1.283548
2026-02-15	TRY	0.025665
2026-02-16	USD	1.000000
2026-02-16	EUR	1.151215
2026-02-16	GBP	1.291863
2026-02-16	TRY	0.025726
2026-02-17	USD	1.000000
2026-02-17	EUR	1.145743
2026-02-17	GBP	1.290666
2026-02-17	TRY	0.025809
2026-02-18	USD	1.000000
2026-02-18	EUR	1.144218
2026-02-18	GBP	1.292005
2026-02-18	TRY	0.025810
2026-02-19	USD	1.000000
2026-02-19	EUR	1.147296
2026-02-19	GBP	1.295707
2026-02-19	TRY	0.025807
2026-02-20	USD	1.000000
2026-02-20	EUR	1.149067
2026-02-20	GBP	1.294885
2026-02-20	TRY	0.025843
2026-02-21	USD	1.000000
2026-02-21	EUR	1.150490
2026-02-21	GBP	1.304861
2026-02-21	TRY	0.025875
2026-02-22	USD	1.000000
2026-02-22	EUR	1.157859
2026-02-22	GBP	1.309902
2026-02-22	TRY	0.025799
2026-02-23	USD	1.000000
2026-02-23	EUR	1.148839
2026-02-23	GBP	1.307254
2026-02-23	TRY	0.025766
2026-02-24	USD	1.000000
2026-02-24	EUR	1.147970
2026-02-24	GBP	1.301415
2026-02-24	TRY	0.025789
2026-02-25	USD	1.000000
2026-02-25	EUR	1.151645
2026-02-25	GBP	1.299947
2026-02-25	TRY	0.025816
2026-02-26	USD	1.000000
2026-02-26	EUR	1.152387
2026-02-26	GBP	1.304553
2026-02-26	TRY	0.025780
2026-02-27	USD	1.000000
2026-02-27	EUR	1.149355
2026-02-27	GBP	1.307660
2026-02-27	TRY	0.025776
2026-02-28	USD	1.000000
2026-02-28	EUR	1.152420
2026-02-28	GBP	1.320365
2026-02-28	TRY	0.025785
2026-03-01	USD	1.000000
2026-03-01	EUR	1.145852
2026-03-01	GBP	1.312282
2026-03-01	TRY	0.025914
2026-03-02	USD	1.000000
2026-03-02	EUR	1.147315
2026-03-02	GBP	1.319777
2026-03-02	TRY	0.025966
2026-03-03	USD	1.000000
2026-03-03	EUR	1.152652
2026-03-03	GBP	1.320322
2026-03-03	TRY	0.025941
2026-03-04	USD	1.000000
2026-03-04	EUR	1.151400
2026-03-04	GBP	1.319282
2026-03-04	TRY	0.025925
2026-03-05	USD	1.000000
2026-03-05	EUR	1.149401
2026-03-05	GBP	1.309428
2026-03-05	TRY	0.025795
2026-03-06	USD	1.000000
2026-03-06	EUR	1.148383
2026-03-06	GBP	1.315558
2026-03-06	TRY	0.025742
2026-03-07	USD	1.000000
2026-03-07	EUR	1.155397
2026-03-07	GBP	1.310074
2026-03-07	TRY	0.025870
2026-03-08	USD	1.000000
2026-03-08	EUR	1.153632
2026-03-08	GBP	1.302443
2026-03-08	TRY	0.025903
2026-03-09	USD	1.000000
2026-03-09	EUR	1.151677
2026-03-09	GBP	1.293312
2026-03-09	TRY	0.025795
2026-03-10	USD	1.000000
2026-03-10	EUR	1.157730
2026-03-10	GBP	1.293431
2026-03-10	TRY	0.025779
2026-03-11	USD	1.000000
2026-03-11	EUR	1.161894
2026-03-11	GBP	1.294491
2026-03-11	TRY	0.025855
2026-03-12	USD	1.000000
2026-03-12	EUR	1.164233
2026-03-12	GBP	1.296534
2026-03-12	TRY	0.025819
2026-03-13	USD	1.000000
2026-03-13	EUR	1.167929
2026-03-13	GBP	1.281981
2026-03-13	TRY	0.025878
2026-03-14	USD	1.000000
2026-03-14	EUR	1.165035
2026-03-14	GBP	1.285432
2026-03-14	TRY	0.025874
2026-03-15	USD	1.000000
2026-03-15	EUR	1.159523
2026-03-15	GBP	1.282413
2026-03-15	TRY	0.025869
2026-03-16	USD	1.000000
2026-03-16	EUR	1.160495
2026-03-16	GBP	1.277938
2026-03-16	TRY	0.026021
2026-03-17	USD	1.000000
2026-03-17	EUR	1.158327
2026-03-17	GBP	1.274519
2026-03-17	TRY	0.025922
2026-03-18	USD	1.000000
2026-03-18	EUR	1.167083
2026-03-18	GBP	1.269745
2026-03-18	TRY	0.025912
2026-03-19	USD	1.000000
2026-03-19	EUR	1.167187
2026-03-19	GBP	1.270569
2026-03-19	TRY	0.025971
2026-03-20	USD	1.000000
2026-03-20	EUR	1.173024
2026-03-20	GBP	1.265243
2026-03-20	TRY	0.025850
2026-03-21	USD	1.000000
2026-03-21	EUR	1.180539
2026-03-21	GBP	1.267826
2026-03-21	TRY	0.025841
2026-03-22	USD	1.000000
2026-03-22	EUR	1.185189
2026-03-22	GBP	1.278173
2026-03-22	TRY	0.025926
2026-03-23	USD	1.000000
2026-03-23	EUR	1.182725
2026-03-23	GBP	1.276443
2026-03-23	TRY	0.025973
2026-03-24	USD	1.000000
2026-03-24	EUR	1.179970
2026-03-24	GBP	1.281042
2026-03-24	TRY	0.026006
2026-03-25	USD	1.000000
2026-03-25	EUR	1.179577
2026-03-25	GBP	1.273613
2026-03-25	TRY	0.026018
2026-03-26	USD	1.000000
2026-03-26	EUR	1.172125
2026-03-26	GBP	1.274713
2026-03-26	TRY	0.026041
2026-03-27	USD	1.000000
2026-03-27	EUR	1.165973
2026-03-27	GBP	1.274490
2026-03-27	TRY	0.025918
2026-03-28	USD	1.000000
2026-03-28	EUR	1.160918
2026-03-28	GBP	1.270314
2026-03-28	TRY	0.025854
2026-03-29	USD	1.000000
2026-03-29	EUR	1.158451
2026-03-29	GBP	1.274475
2026-03-29	TRY	0.025890
2026-03-30	USD	1.000000
2026-03-30	EUR	1.153134
2026-03-30	GBP	1.282591
2026-03-30	TRY	0.025806
2026-03-31	USD	1.000000
2026-03-31	EUR	1.149969
2026-03-31	GBP	1.274201
2026-03-31	TRY	0.025720
2026-04-01	USD	1.000000
2026-04-01	EUR	1.147265
2026-04-01	GBP	1.273277
2026-04-01	TRY	0.025628
2026-04-02	USD	1.000000
2026-04-02	EUR	1.156123
2026-04-02	GBP	1.272902
2026-04-02	TRY	0.025656
2026-04-03	USD	1.000000
2026-04-03	EUR	1.164768
2026-04-03	GBP	1.266042
2026-04-03	TRY	0.025537
2026-04-04	USD	1.000000
2026-04-04	EUR	1.164980
2026-04-04	GBP	1.272008
2026-04-04	TRY	0.025421
2026-04-05	USD	1.000000
2026-04-05	EUR	1.160437
2026-04-05	GBP	1.270114
2026-04-05	TRY	0.025462
2026-04-06	USD	1.000000
2026-04-06	EUR	1.161789
2026-04-06	GBP	1.270781
2026-04-06	TRY	0.025492
2026-04-07	USD	1.000000
2026-04-07	EUR	1.157834
2026-04-07	GBP	1.273948
2026-04-07	TRY	0.025484
2026-04-08	USD	1.000000
2026-04-08	EUR	1.166099
2026-04-08	GBP	1.271664
2026-04-08	TRY	0.025638
2026-04-09	USD	1.000000
2026-04-09	EUR	1.171612
2026-04-09	GBP	1.276886
2026-04-09	TRY	0.025696
2026-04-10	USD	1.000000
2026-04-10	EUR	1.169085
2026-04-10	GBP	1.270053
2026-04-10	TRY	0.025604
2026-04-11	USD	1.000000
2026-04-11	EUR	1.169007
2026-04-11	GBP	1.276307
2026-04-11	TRY	0.025729
2026-04-12	USD	1.000000
2026-04-12	EUR	1.173921
2026-04-12	GBP	1.276362
2026-04-12	TRY	0.025508
2026-04-13	USD	1.000000
2026-04-13	EUR	1.174339
2026-04-13	GBP	1.275419
2026-04-13	TRY	0.025417
2026-04-14	USD	1.000000
2026-04-14	EUR	1.170978
2026-04-14	GBP	1.279495
2026-04-14	TRY	0.025322
2026-04-15	USD	1.000000
2026-04-15	EUR	1.167054
2026-04-15	GBP	1.280449
2026-04-15	TRY	0.025208
2026-04-16	USD	1.000000
2026-04-16	EUR	1.157503
2026-04-16	GBP	1.282012
2026-04-16	TRY	0.025315
2026-04-17	USD	1.000000
2026-04-17	EUR	1.154598
2026-04-17	GBP	1.273324
2026-04-17	TRY	0.025272
2026-04-18	USD	1.000000
2026-04-18	EUR	1.152085
2026-04-18	GBP	1.274871
2026-04-18	TRY	0.025396
2026-04-19	USD	1.000000
2026-04-19	EUR	1.144536
2026-04-19	GBP	1.270116
2026-04-19	TRY	0.025445
2026-04-20	USD	1.000000
2026-04-20	EUR	1.146416
2026-04-20	GBP	1.276252
2026-04-20	TRY	0.025309
2026-04-21	USD	1.000000
2026-04-21	EUR	1.146759
2026-04-21	GBP	1.267098
2026-04-21	TRY	0.025259
2026-04-22	USD	1.000000
2026-04-22	EUR	1.142890
2026-04-22	GBP	1.261526
2026-04-22	TRY	0.025189
2026-04-23	USD	1.000000
2026-04-23	EUR	1.143910
2026-04-23	GBP	1.260917
2026-04-23	TRY	0.025195
2026-04-24	USD	1.000000
2026-04-24	EUR	1.145439
2026-04-24	GBP	1.264825
2026-04-24	TRY	0.025150
2026-04-25	USD	1.000000
2026-04-25	EUR	1.140820
2026-04-25	GBP	1.261408
2026-04-25	TRY	0.025152
2026-04-26	USD	1.000000
2026-04-26	EUR	1.143038
2026-04-26	GBP	1.262383
2026-04-26	TRY	0.025112
2026-04-27	USD	1.000000
2026-04-27	EUR	1.149443
2026-04-27	GBP	1.255352
2026-04-27	TRY	0.025064
2026-04-28	USD	1.000000
2026-04-28	EUR	1.155295
2026-04-28	GBP	1.260914
2026-04-28	TRY	0.025080
2026-04-29	USD	1.000000
2026-04-29	EUR	1.146912
2026-04-29	GBP	1.264488
2026-04-29	TRY	0.025164
2026-04-30	USD	1.000000
2026-04-30	EUR	1.146136
2026-04-30	GBP	1.280225
2026-04-30	TRY	0.025178
2026-05-01	USD	1.000000
2026-05-01	EUR	1.150007
2026-05-01	GBP	1.275753
2026-05-01	TRY	0.025120
2026-05-02	USD	1.000000
2026-05-02	EUR	1.151361
2026-05-02	GBP	1.276899
2026-05-02	TRY	0.025061
2026-05-03	USD	1.000000
2026-05-03	EUR	1.152085
2026-05-03	GBP	1.277635
2026-05-03	TRY	0.025005
2026-05-04	USD	1.000000
2026-05-04	EUR	1.147070
2026-05-04	GBP	1.276679
2026-05-04	TRY	0.025039
2026-05-05	USD	1.000000
2026-05-05	EUR	1.149235
2026-05-05	GBP	1.276577
2026-05-05	TRY	0.024933
2026-05-06	USD	1.000000
2026-05-06	EUR	1.151932
2026-05-06	GBP	1.280899
2026-05-06	TRY	0.024923
2026-05-07	USD	1.000000
2026-05-07	EUR	1.149976
2026-05-07	GBP	1.274676
2026-05-07	TRY	0.025020
2026-05-08	USD	1.000000
2026-05-08	EUR	1.150301
2026-05-08	GBP	1.276339
2026-05-08	TRY	0.025025
2026-05-09	USD	1.000000
2026-05-09	EUR	1.142616
2026-05-09	GBP	1.278070
2026-05-09	TRY	0.024972
2026-05-10	USD	1.000000
2026-05-10	EUR	1.144831
2026-05-10	GBP	1.273540
2026-05-10	TRY	0.024943
2026-05-11	USD	1.000000
2026-05-11	EUR	1.142459
2026-05-11	GBP	1.266662
2026-05-11	TRY	0.024887
2026-05-12	USD	1.000000
2026-05-12	EUR	1.139822
2026-05-12	GBP	1.262311
2026-05-12	TRY	0.024701
2026-05-13	USD	1.000000
2026-05-13	EUR	1.144800
2026-05-13	GBP	1.257825
2026-05-13	TRY	0.024691
2026-05-14	USD	1.000000
2026-05-14	EUR	1.147112
2026-05-14	GBP	1.257841
2026-05-14	TRY	0.024710
2026-05-15	USD	1.000000
2026-05-15	EUR	1.157277
2026-05-15	GBP	1.262719
2026-05-15	TRY	0.024760
2026-05-16	USD	1.000000
2026-05-16	EUR	1.158838
2026-05-16	GBP	1.258032
2026-05-16	TRY	0.024713
2026-05-17	USD	1.000000
2026-05-17	EUR	1.163013
2026-05-17	GBP	1.246922
2026-05-17	TRY	0.024723
2026-05-18	USD	1.000000
2026-05-18	EUR	1.167114
2026-05-18	GBP	1.251461
2026-05-18	TRY	0.024813
2026-05-19	USD	1.000000
2026-05-19	EUR	1.161695
2026-05-19	GBP	1.245996
2026-05-19	TRY	0.024817
2026-05-20	USD	1.000000
2026-05-20	EUR	1.161255
2026-05-20	GBP	1.244551
2026-05-20	TRY	0.024840
2026-05-21	USD	1.000000
2026-05-21	EUR	1.162573
2026-05-21	GBP	1.246242
2026-05-21	TRY	0.024883
2026-05-22	USD	1.000000
2026-05-22	EUR	1.161880
2026-05-22	GBP	1.242217
2026-05-22	TRY	0.024938
2026-05-23	USD	1.000000
2026-05-23	EUR	1.160178
2026-05-23	GBP	1.251731
2026-05-23	TRY	0.024969
2026-05-24	USD	1.000000
2026-05-24	EUR	1.164000
2026-05-24	GBP	1.259119
2026-05-24	TRY	0.025076
2026-05-25	USD	1.000000
2026-05-25	EUR	1.159766
2026-05-25	GBP	1.262821
2026-05-25	TRY	0.025022
2026-05-26	USD	1.000000
2026-05-26	EUR	1.155070
2026-05-26	GBP	1.259391
2026-05-26	TRY	0.025111
2026-05-27	USD	1.000000
2026-05-27	EUR	1.159170
2026-05-27	GBP	1.264078
2026-05-27	TRY	0.025032
2026-05-28	USD	1.000000
2026-05-28	EUR	1.160009
2026-05-28	GBP	1.260427
2026-05-28	TRY	0.025012
2026-05-29	USD	1.000000
2026-05-29	EUR	1.163709
2026-05-29	GBP	1.259131
2026-05-29	TRY	0.024922
2026-05-30	USD	1.000000
2026-05-30	EUR	1.162990
2026-05-30	GBP	1.257790
2026-05-30	TRY	0.024832
2026-05-31	USD	1.000000
2026-05-31	EUR	1.157796
2026-05-31	GBP	1.261023
2026-05-31	TRY	0.024846
2026-06-01	USD	1.000000
2026-06-01	EUR	1.162086
2026-06-01	GBP	1.250802
2026-06-01	TRY	0.024824
2026-06-02	USD	1.000000
2026-06-02	EUR	1.157097
2026-06-02	GBP	1.252732
2026-06-02	TRY	0.024821
2026-06-03	USD	1.000000
2026-06-03	EUR	1.155075
2026-06-03	GBP	1.245579
2026-06-03	TRY	0.024746
2026-06-04	USD	1.000000
2026-06-04	EUR	1.160749
2026-06-04	GBP	1.240703
2026-06-04	TRY	0.024732
2026-06-05	USD	1.000000
2026-06-05	EUR	1.157143
2026-06-05	GBP	1.239224
2026-06-05	TRY	0.024615
2026-06-06	USD	1.000000
2026-06-06	EUR	1.163867
2026-06-06	GBP	1.244139
2026-06-06	TRY	0.024451
2026-06-07	USD	1.000000
2026-06-07	EUR	1.174673
2026-06-07	GBP	1.244940
2026-06-07	TRY	0.024338
2026-06-08	USD	1.000000
2026-06-08	EUR	1.178107
2026-06-08	GBP	1.246327
2026-06-08	TRY	0.024226
2026-06-09	USD	1.000000
2026-06-09	EUR	1.185284
2026-06-09	GBP	1.245597
2026-06-09	TRY	0.024210
2026-06-10	USD	1.000000
2026-06-10	EUR	1.187444
2026-06-10	GBP	1.242760
2026-06-10	TRY	0.024206
2026-06-11	USD	1.000000
2026-06-11	EUR	1.195126
2026-06-11	GBP	1.245049
2026-06-11	TRY	0.024295
2026-06-12	USD	1.000000
2026-06-12	EUR	1.192658
2026-06-12	GBP	1.241295
2026-06-12	TRY	0.024350
2026-06-13	USD	1.000000
2026-06-13	EUR	1.189005
2026-06-13	GBP	1.243860
2026-06-13	TRY	0.024273
2026-06-14	USD	1.000000
2026-06-14	EUR	1.184611
2026-06-14	GBP	1.240336
2026-06-14	TRY	0.024349
2026-06-15	USD	1.000000
2026-06-15	EUR	1.180093
2026-06-15	GBP	1.234804
2026-06-15	TRY	0.024314
2026-06-16	USD	1.000000
2026-06-16	EUR	1.172950
2026-06-16	GBP	1.223041
2026-06-16	TRY	0.024338
2026-06-17	USD	1.000000
2026-06-17	EUR	1.169781
2026-06-17	GBP	1.223796
2026-06-17	TRY	0.024377
2026-06-18	USD	1.000000
2026-06-18	EUR	1.172332
2026-06-18	GBP	1.221722
2026-06-18	TRY	0.024398
2026-06-19	USD	1.000000
2026-06-19	EUR	1.169109
2026-06-19	GBP	1.222092
2026-06-19	TRY	0.024464
2026-06-20	USD	1.000000
2026-06-20	EUR	1.169479
2026-06-20	GBP	1.222574
2026-06-20	TRY	0.024389
2026-06-21	USD	1.000000
2026-06-21	EUR	1.166670
2026-06-21	GBP	1.214573
2026-06-21	TRY	0.024275
2026-06-22	USD	1.000000
2026-06-22	EUR	1.167398
2026-06-22	GBP	1.213546
2026-06-22	TRY	0.024277
2026-06-23	USD	1.000000
2026-06-23	EUR	1.170189
2026-06-23	GBP	1.206482
2026-06-23	TRY	0.024227
2026-06-24	USD	1.000000
2026-06-24	EUR	1.171147
2026-06-24	GBP	1.201207
2026-06-24	TRY	0.024249
2026-06-25	USD	1.000000
2026-06-25	EUR	1.172511
2026-06-25	GBP	1.193574
2026-06-25	TRY	0.024400
2026-06-26	USD	1.000000
2026-06-26	EUR	1.176483
2026-06-26	GBP	1.191901
2026-06-26	TRY	0.024285
2026-06-27	USD	1.000000
2026-06-27	EUR	1.177634
2026-06-27	GBP	1.195721
2026-06-27	TRY	0.024259
2026-06-28	USD	1.000000
2026-06-28	EUR	1.179537
2026-06-28	GBP	1.206322
2026-06-28	TRY	0.024299
2026-06-29	USD	1.000000
2026-06-29	EUR	1.181828
2026-06-29	GBP	1.205654
2026-06-29	TRY	0.024296
2026-06-30	USD	1.000000
2026-06-30	EUR	1.182121
2026-06-30	GBP	1.216497
2026-06-30	TRY	0.024232
\.

COMMIT;

-- Fresh planner statistics (also used by list_tables for approximate row counts).
ANALYZE finance.merchant_categories, finance.merchants, finance.customers, finance.accounts, finance.transactions, finance.fx_rates;
