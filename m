Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652705;
	b=yrfS4rglDOqmmovR2rjuG4cmnpWR1Tpqzi5Rw6DPbD/IPSM1IRPvrqDHDDuzDec+o1SS
	 BtJnQtKZH+mPzElBhFsw+BsmnsjiivmLhMNJGC7eLlQrcBn9vBqZLL1lV0MMS/kMMYrdD
	 NOy1ZblPPwA1ZlFrtvx5hBoqccmJS1JDBhu7v6kYKkwqIfJxIEeJzMK94btxVa/kmkgcf
	 xtOth/dGDND/Zb7SniK0sKAAkXNtjbSc0ZP0DONXUofKVYXgBPaPLgUx7Rme64P2k3KGA
	 NVn3mo/nevq7eWIW24Mv2MZXWeXQpto04YcNsAqH7uVptKVW/4M30cF+JPmLKqOS5qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652705;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MIExL4BPwN5VDvCyHr2eUKRTjS4snzDTmRzpGRp4d3A=;
	b=4BgdCyrk6VIMwHwyLbLLh1sxU/mHidjXkNSIiMqYvVuwXAXoiCSPh28+5mf0c6xW8Okn
	 XZehsqYaqjulwRXl0yt8lCngumOriqC4R0qhZ0xfSZGVERc2bLsewocyj5xkq0OVaXIsj
	 fmpLlcndZbz5pWXVBQF/k4+cdLvvo9q/dpskIPW4oTf9TOpMp7skDO82BX+gO52O69Cge
	 9ly4cu6UNfYWuh8UP2MTijqDmYKDtFUikt5mDAm3zVWuGUzIzTXCNKA5vrezGIgh2wbnL
	 N3lhxoJFvvptFNPAGxXFQZwKWajwMfsfeZUu1jo41rOqlXQbMIiO02V2XLZEJdnJ7bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lDqr1AWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.77
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazolkn19013077.outbound.protection.outlook.com [52.103.43.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD08606A33E;
	Mon,  7 Dec 2026 14:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD08606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lDqr1AWB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mmPnH936u6dm8yT1lV8LwQOMnn1520aR2uWmx39izNzkxDwSNYuW+ad7IINLavBHTG1dGuixJT6yYI6GyWZ7pJkR8ZDjNHs0JTPovpvjYqJ2JzXcXLue1OYIWFSJk7cYCyd/9QqhlvYVSZOgTHz/1PxQ/agk3sutFwAh+qtpYGV5vjiZsJ8av62qg3MfG3rhmigrCzXKoc9uQzIn3t8NXqcmdLsi/3wD59H7hpiwmniWdulI4x4boAjnw0z7QM2iXAZn7E8sdfljpvBVOyKVqOXOCnn7DRyUd2mH05c9gi+RTEEfJPKZMfx/RhDl7H1NS4ULCVDBBHEvQexxXaA/vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MIExL4BPwN5VDvCyHr2eUKRTjS4snzDTmRzpGRp4d3A=;
 b=hEiMKWjzEZlY9jo8Ea/aH5k9DQsLwiwKDnh1KX1qni5Lpsgd/Wrt297bFBcJN38Bnyc49oAjYihiCk4hVPwPX8mwMQ8aTlanVwl3tUhJwbdPQeeK36rWo+SShzIC5t9WkNTVspfS/YVpM0d8fX1kHpeD/bR6o7y+qntURi2z4blwFQQZt/fOVjjaDoY19ZVD2Yp5yRT8sXNrbcR4O8ryZcxjhOGN9Xdi8TvC0NsDQCTcQMhxo0Jq+4+W6g8GGB3MXem2Wqx9INkdBpjyA4vAlA2xgoP5jRjDmrCSxQ81LuY0pBV3twR8DVsLIuOaXJyTdBG/r3bFMqJUxyA8b78oQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MIExL4BPwN5VDvCyHr2eUKRTjS4snzDTmRzpGRp4d3A=;
 b=lDqr1AWB71jwTli6auBF4Yd3Oe/ZbTv4vMx2+jJToCA9FZVWModA8bqYmrxf+C/cUR3XfQ47uPHkn698vdYNlCRMpa6LROp4VmwCW+cAR1C51effWiPr4bpuc13MWb6FNYDY5ATEX7G8IDdoTrOtuUIvSh2A2VrNdlwwFjWHzIOouetcXjbGJcvI/7d2EHm86nZa/26IZkjdrFYfX3sFHLTsont/5uB6np4p6CG3OS85rBsk9AazESXfDaG39LViWFTN0xPjjeJIaxzKOyqAGLicdBIOOxhyj+lLpMR6ta24PlK0Led6xq045xwgZa540a5jRw33n8h8/4vPlwtS/w==
Received: from OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 (2603:1096:604:31c::7) by OSNPR01MB7434.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Mon, 7 Dec 2026 14:11:39 +0000
Received: from OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 ([fe80::eff:b90b:51bc:7345]) by OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 ([fe80::eff:b90b:51bc:7345%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 14:11:39 +0000
From: slack up <yxcnew@outlook.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Xiaochun Yu <yxcnew@outlook.com>
Subject: [RFC PATCH v2 3/3] KVM: riscv: selftests: Add Vector owner regression tests
Date: Mon, 7 Dec 2026 13:22:07 +0000
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
References: <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SE2P216CA0172.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2ca::17) To OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 (2603:1096:604:31c::7)
Message-ID:
 <OSNPR01MB7388298741EABD9F0AC7DE7AC2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: OSNPR01MB7388:EE_|OSNPR01MB7434:EE_
X-MS-PublicTrafficType: Email
client-request-id: 03621bed-06c1-43f6-add6-498ce6d3fb4f
request-id: 6c49fcb9-be61-4aee-8129-08df546c0237
X-MS-Office365-Filtering-Correlation-Id: 6c49fcb9-be61-4aee-8129-08df546c0237
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|5072599009|260925184616899003|19110799012|41001999006|12121999013|51005399006|15080799012|8060799015|25010399006|24021099003|3412199025|440099028|12091999003|40105399003|30101999006|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?31MzxGG0sgLKeVlcfvkIVzAtkzeRqtmI0s46FsuKTxOxx8EmbL7Psx6A5YPp?=
 =?us-ascii?Q?Bo0Ah7kP1w+Mret+0H8aeMg1Inak4GMCLomIHYHuDEz7tNqjqEgeicvxpVWn?=
 =?us-ascii?Q?eoRs9CMI5pGlPg3tDt1TfugYNjbMRdHjJeDBAu2h52mU9KPah6pYuVbcs7Td?=
 =?us-ascii?Q?SEFQUZ6jgHZsYs3Gca5umvxterGKQ8QKoaKHsTuhGFdsXehvdscBHaEefC2i?=
 =?us-ascii?Q?iXSE5a8LKn+5bqNvLXtq5yPv8Vg3lRULrDB8O0VPnVSOWUmuKCRvPsl0vA/p?=
 =?us-ascii?Q?qvDZQtDAmDF4YIUHKSJt/lnLFWkLyiTZ4gkvdcrl6n9oq/zmPFEU3VVyD6Ak?=
 =?us-ascii?Q?Ip+2jy3ZsY/ZwUGUmhxexTZ3Fofo4xwOBwYX9CDsHMOh45nqtSEcIwl+QwtH?=
 =?us-ascii?Q?6+hJaWam8LeHGIa56lE9tp2nxcfuWiQ2Cd5JAkPsm+gktpnhHTr6RiwIZO/I?=
 =?us-ascii?Q?Ds2W4MLFtL32QifE/CxybW3EPdpUz8frxUX/ZRvD5O7vsfmBLePueSUVSW37?=
 =?us-ascii?Q?RJln9rXChb24uEGw0sa8P5LL7DlMrpfV8maYaKfT2Um4SuNer/i9skj7tRoj?=
 =?us-ascii?Q?NWD9cuqQ/JkGjO9sg0rlC08F/DRV0jQHJGYKRYxqbI3h92Twv+390cwPKdZx?=
 =?us-ascii?Q?pxHFGIWoeJ6H0ClbwKUXlJgm+b+LN59pUQeLMqSkTz0cG5D0FVULFoTkAMU6?=
 =?us-ascii?Q?B9dJtIJWJnQo50I/N7ZcMExM4PO88bZy8sb9w1UszZRRY0P5dRvOUqMeM/JY?=
 =?us-ascii?Q?wXbNU3MqA2tpYB1KZgIxipRmLhXvn8VofhmUfXGoersijjfDrv3lK2DLXvzE?=
 =?us-ascii?Q?v+sQak7s8eXr7tCmCJFlnsZC4/cd1gw3O/v9Uofk+lQNBHIlse5CSEBCPz39?=
 =?us-ascii?Q?//qgnPR8nTWS4N0WYSrW1CdNOyH+bvy+MRdDAp3AwsRzqyFIynV3scGK7Qc9?=
 =?us-ascii?Q?eY9OcwQb7pnIsz0toKxGoU+OcV747E/t4nKtOowCjklXGS18psLks0lLqFRv?=
 =?us-ascii?Q?fJJTmFPWeYcqu5pS42T/VvcIYOuqCGnw5ZY7plnr3Lxi0DEsoxtV7eKIkjGZ?=
 =?us-ascii?Q?4qIDVbqJSQs82GqfnyldeRU0pj602A=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Vp/5E5Zp4Ab5fTNW9gQd000Tmhfn5JkZy81KFfyiaR8Azv4DhXMPMxi0WzLx?=
 =?us-ascii?Q?Cm6slaI5B5K3TFQFU+IeJvu2sjwLOTcGWsNRUQjnxCsTMluowrJQKcEB9ZlR?=
 =?us-ascii?Q?epc5+KZABrNX0XsvB/OlGBD5bTxvcqnGU15aqMqrd8KMn1mcbeIROS5dNSrg?=
 =?us-ascii?Q?pjhFbSDKPJBVtbdS7QXqBOA+oegj9G/LagLV4KuwgmmRX/cMwuplN0fZHL0W?=
 =?us-ascii?Q?gXNEKbUPet0RYpC59ngBW+CKNYrPMuOOw5apDGIqZy+6t+DYtcKsIJrQHOzO?=
 =?us-ascii?Q?A72o4OH1i8mbBdU1bazgGzcQ9ml7PW/+yiwQot27D+O9RlAghUOD4MkSmxZ+?=
 =?us-ascii?Q?sXVlLcnozOXyoccZvUcLdI9SjOmsyZnTjNlxKiHG6FrleBz7c6CljB1l8N7k?=
 =?us-ascii?Q?PQ2VOXUkPctgqDURIGlDyj2mG7U1ZycsZ4E0QM3Wvx8rKjjpTuQcBgmd8gKR?=
 =?us-ascii?Q?Nal1DqgFztlBk70VOCq3H/ul8tjdYlWITmpf4AYXNK/8SjKgAWG80YuF4GI4?=
 =?us-ascii?Q?teNy6ptcysuSsmH0JYBS8IRxZH7/Tc694Rdrod/DgqZrYlMM8JGE7VEAsVIz?=
 =?us-ascii?Q?p430+gS6sjDLeOsduxRDpKm1BskTzeDIIxQXlf4oYdxlrChsmgmUSqgZzTsu?=
 =?us-ascii?Q?Qbhr6EJYlRdaHfl87N4wYLn4+GG7596SVYyoNDrnFlsuK6/HJgVbjQ/fE0m3?=
 =?us-ascii?Q?fIigSXxbmqSveBIqQSxTfHo+rmzIUw7R4W0IoNHBqj+ay6C7QBxWJqxexnny?=
 =?us-ascii?Q?yGoSsdhfBTKfgbJqUE5m5EGm+ehOdF1A4J0aZ7rU5y6vbfsNldehmF/7NVRx?=
 =?us-ascii?Q?BGNMqwcBd9VcNAjSJrf053Ap8C3pVL4pg3n44ZQWwdLcmgZkeW9788UrbBPW?=
 =?us-ascii?Q?SahjpQJNhPaI4zJSEQNERoyJdTJR7QZ3im2erR6xzlykKNOPq/u+xLYv8kkI?=
 =?us-ascii?Q?zmxyUFL73K4S9wTvXUPSWjxktlinTVnvJ0ZwrLL12+wdz0mR0oC7Fu+ie5GL?=
 =?us-ascii?Q?buF1W1APL158MJOoCwJ8m/4DrKNIhTAEp662f9gWSheGiWVVMeqE/VEs5KdN?=
 =?us-ascii?Q?J8ym6XAr0cTvxj+DaK3P2nsZdC6CCFShADwjKUb0cuer7vlWxqDsUjd/V3Ed?=
 =?us-ascii?Q?gHETRxqFYNdczr7qP48IY7SchLFOqhUTyEymZwdgVLObWSrl2sLGB1h7VmWi?=
 =?us-ascii?Q?KtTNmgWGw7zZWh1mtPyxjzYZkt+y8mOGhKCFG0YqKALJgBTZTwWxmSb4BuGd?=
 =?us-ascii?Q?ThRfzYYNiPUj4wFoQBGC0goTSRd1eJOpeCg/9oDlLOwyWH7dQTPCrLEM1pqx?=
 =?us-ascii?Q?cvoXLNkmEOn7dinvyhEXNWS8uKolH07y6dST8lkix/iOzGGB9ShzZM8N/Gbr?=
 =?us-ascii?Q?Wd4YQZR3EVQkaCvAKJKEZpwM0gi6?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c49fcb9-be61-4aee-8129-08df546c0237
X-MS-Exchange-CrossTenant-AuthSource: OSNPR01MB7388.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:11:38.8205
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR01MB7434

From: Xiaochun Yu <yxcnew@outlook.com>

Add focused tests for the correctness boundaries of a resident guest
Vector owner.

The lifetime test leaves a keeper VM open, destroys a vCPU with resident
Vector data, then creates a new vCPU and verifies that it cannot inherit
the old data. The keeper prevents a last-VM teardown from disabling KVM
and clearing the per-hart state that the test is intended to exercise.

The ONE_REG test checks that GET preserves guest data and SET becomes
visible on the next entry. The fault test crosses into a protected page to
verify that a partially completed SET_ONE_REG copy cannot leave stale
hardware state visible to the guest.

Keep each Vector access and its bare SBI exit in one inline assembly block
so caller-saved v0 cannot be clobbered by a C ucall. Use common selftest
helpers for CPU affinity, mappings and register access. Pin each test to
one host CPU so the same-hart owner path is deterministic when the optional
optimization is enabled, and size the Vector buffers for architectural
maximum VLEN.

Development note: OpenAI Codex assisted with source analysis, selftest
drafting, test orchestration and changelog preparation.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Xiaochun Yu <yxcnew@outlook.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   3 +
 .../kvm/riscv/vector_owner_fault_test.c       | 110 +++++++++++++
 .../kvm/riscv/vector_owner_lifetime_test.c    |  94 ++++++++++++
 .../kvm/riscv/vector_owner_onereg_test.c      | 145 ++++++++++++++++++
 .../selftests/kvm/riscv/vector_owner_test.h   |  85 ++++++++++
 5 files changed, 437 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_lifetime_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_onereg_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_test.h

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d76..2c8c4d600 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -236,6 +236,9 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
+TEST_GEN_PROGS_riscv += riscv/vector_owner_lifetime_test
+TEST_GEN_PROGS_riscv += riscv/vector_owner_onereg_test
+TEST_GEN_PROGS_riscv += riscv/vector_owner_fault_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
 TEST_GEN_PROGS_riscv += coalesced_io_test
diff --git a/tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c b/tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c
new file mode 100644
index 000000000..7c4d088af
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Check that failed Vector SET_ONE_REG copies cannot leave a stale owner. */
+#include <errno.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include <asm/ptrace.h>
+
+#include "kvm_syscalls.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "ucall_common.h"
+#include "vector_owner_test.h"
+
+#define OLD_PATTERN 0x31
+#define NEW_PATTERN 0xa7
+
+static unsigned char source[RISCV_MAX_VLENB] __aligned(64);
+static unsigned char observed[RISCV_MAX_VLENB] __aligned(64);
+
+static void guest_code(void)
+{
+	unsigned long i, vlenb;
+
+	csr_set(CSR_SSTATUS, SR_VS_INITIAL);
+	vlenb = csr_read(CSR_VLENB);
+	GUEST_ASSERT(vlenb && vlenb <= RISCV_MAX_VLENB);
+	for (i = 0; i < vlenb; i++)
+		source[i] = OLD_PATTERN;
+
+	vector_load_bare_ucall_store(source, observed, vlenb);
+	GUEST_DONE();
+}
+
+static void run_to(struct kvm_vcpu *vcpu, u64 expected)
+{
+	struct ucall uc;
+	u64 cmd;
+
+	vcpu_run(vcpu);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, expected);
+}
+
+int main(void)
+{
+	unsigned char expected[RISCV_MAX_VLENB] __aligned(64) = {};
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpu;
+	struct kvm_one_reg reg;
+	unsigned char *mapping;
+	unsigned long i, vlenb;
+	u64 vlenb_id, v0_id, size;
+	long page_size;
+	bool changed = false;
+	int ret, saved_errno;
+
+	pin_self_to_any_cpu();
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	TEST_REQUIRE(__vcpu_has_isa_ext(vcpu, KVM_RISCV_ISA_EXT_V));
+	vm_init_vector_tables(vm);
+	vcpu_init_vector_tables(vcpu);
+	vlenb_id = KVM_REG_RISCV | KVM_REG_RISCV_VECTOR |
+		KVM_REG_SIZE_ULONG | KVM_REG_RISCV_VECTOR_CSR_REG(vlenb);
+	vlenb = vcpu_get_reg(vcpu, vlenb_id);
+	TEST_ASSERT(vlenb && vlenb <= RISCV_MAX_VLENB &&
+		    !(vlenb & (vlenb - 1)), "bad vlenb: %lu", vlenb);
+	size = (u64)__builtin_ctzl(vlenb) << KVM_REG_SIZE_SHIFT;
+	v0_id = KVM_REG_RISCV | KVM_REG_RISCV_VECTOR | size |
+		KVM_REG_RISCV_VECTOR_REG(0);
+
+	page_size = sysconf(_SC_PAGESIZE);
+	TEST_ASSERT(page_size > 0 && vlenb <= 2 * page_size, "bad page size");
+	mapping = kvm_mmap(2 * page_size, PROT_READ | PROT_WRITE,
+			   MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	memset(mapping, NEW_PATTERN, page_size);
+	ret = mprotect(mapping + page_size, page_size, PROT_NONE);
+	TEST_ASSERT(!ret, "mprotect failed: %d", errno);
+	reg.id = v0_id;
+	reg.addr = (u64)(mapping + page_size - vlenb / 2);
+
+	run_to(vcpu, UCALL_NONE);
+	ret = __vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &reg);
+	saved_errno = errno;
+	TEST_ASSERT(ret == -1 && saved_errno == EFAULT,
+		    "SET should fault: ret=%d errno=%d", ret, saved_errno);
+	ret = __vcpu_get_reg(vcpu, v0_id, expected);
+	TEST_ASSERT(!ret, "GET v0 after failed SET: %d", ret);
+
+	/* Compare with memory, without assuming an exact partial-copy length. */
+	run_to(vcpu, UCALL_DONE);
+	sync_global_from_guest(vm, observed);
+	for (i = 0; i < vlenb; i++)
+		changed |= expected[i] != OLD_PATTERN;
+	TEST_ASSERT(changed, "failed copy did not exercise a memory update");
+	for (i = 0; i < vlenb; i++)
+		TEST_ASSERT(observed[i] == expected[i],
+			    "partial fault byte %lu: guest=%#x memory=%#x",
+			    i, observed[i], expected[i]);
+
+	pr_info("Vector SET_ONE_REG partial fault test passed (vlenb=%lu)\n",
+		vlenb);
+	kvm_vm_free(vm);
+	kvm_munmap(mapping, 2 * page_size);
+	return 0;
+}
diff --git a/tools/testing/selftests/kvm/riscv/vector_owner_lifetime_test.c b/tools/testing/selftests/kvm/riscv/vector_owner_lifetime_test.c
new file mode 100644
index 000000000..af2c0dce8
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/vector_owner_lifetime_test.c
@@ -0,0 +1,94 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Validate that a stale per-hart Vector owner from a destroyed vCPU cannot
+ * be treated as the owner of a different vCPU.
+ */
+#include <stdio.h>
+
+#include <asm/ptrace.h>
+
+#include "kvm_syscalls.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "ucall_common.h"
+#include "vector_owner_test.h"
+
+#define OLD_PATTERN 0x5d
+
+static unsigned char old_source[RISCV_MAX_VLENB] __aligned(64);
+static unsigned char new_observed[RISCV_MAX_VLENB] __aligned(64);
+
+static void old_guest(void)
+{
+	unsigned long i, vlenb;
+
+	csr_set(CSR_SSTATUS, SR_VS_INITIAL);
+	vlenb = csr_read(CSR_VLENB);
+	GUEST_ASSERT(vlenb && vlenb <= RISCV_MAX_VLENB);
+	for (i = 0; i < vlenb; i++)
+		old_source[i] = OLD_PATTERN;
+	vector_load_bare_ucall(old_source, vlenb);
+	GUEST_FAIL("old vCPU unexpectedly resumed");
+}
+
+static void new_guest(void)
+{
+	unsigned long i, vlenb;
+
+	csr_set(CSR_SSTATUS, SR_VS_INITIAL);
+	vlenb = csr_read(CSR_VLENB);
+	GUEST_ASSERT(vlenb && vlenb <= RISCV_MAX_VLENB);
+	vector_store(new_observed, vlenb);
+	for (i = 0; i < vlenb; i++)
+		GUEST_ASSERT_EQ(new_observed[i], 0);
+	GUEST_DONE();
+}
+
+static void run_to(struct kvm_vcpu *vcpu, u64 expected)
+{
+	struct ucall uc;
+	u64 cmd;
+
+	vcpu_run(vcpu);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, expected);
+}
+
+static struct kvm_vm *create_vector_vm(struct kvm_vcpu **vcpu,
+				       void (*guest_code)(void))
+{
+	struct kvm_vm *vm;
+
+	vm = vm_create_with_one_vcpu(vcpu, guest_code);
+	TEST_REQUIRE(__vcpu_has_isa_ext(*vcpu, KVM_RISCV_ISA_EXT_V));
+	vm_init_vector_tables(vm);
+	vcpu_init_vector_tables(*vcpu);
+	return vm;
+}
+
+int main(void)
+{
+	struct kvm_vm *keeper_vm, *old_vm, *new_vm;
+	struct kvm_vcpu *old_vcpu, *new_vcpu;
+
+	pin_self_to_any_cpu();
+	/*
+	 * Keep one VM alive while old_vm is destroyed. This prevents a 1=>0
+	 * transition from disabling KVM and clearing per-CPU owner state before
+	 * new_vm can test the vCPU lifetime boundary.
+	 */
+	keeper_vm = vm_create_barebones();
+	old_vm = create_vector_vm(&old_vcpu, old_guest);
+	run_to(old_vcpu, UCALL_NONE);
+	kvm_vm_free(old_vm);
+
+	new_vm = create_vector_vm(&new_vcpu, new_guest);
+	run_to(new_vcpu, UCALL_DONE);
+	kvm_vm_free(new_vm);
+	kvm_vm_free(keeper_vm);
+
+	pr_info("Vector owner lifetime test passed\n");
+	return 0;
+}
diff --git a/tools/testing/selftests/kvm/riscv/vector_owner_onereg_test.c b/tools/testing/selftests/kvm/riscv/vector_owner_onereg_test.c
new file mode 100644
index 000000000..76aad243e
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/vector_owner_onereg_test.c
@@ -0,0 +1,145 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Validate RISC-V KVM Vector KVM_GET/SET_ONE_REG interactions while the
+ * vCPU repeatedly runs on one physical CPU.
+ */
+#include <stdio.h>
+#include <string.h>
+
+#include <asm/ptrace.h>
+
+#include "kvm_syscalls.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "ucall_common.h"
+#include "vector_owner_test.h"
+
+#define GUEST_PATTERN 0x31
+#define SET_PATTERN 0xa7
+
+static unsigned char guest_source[RISCV_MAX_VLENB] __aligned(64);
+static unsigned char guest_after_get[RISCV_MAX_VLENB] __aligned(64);
+static unsigned char guest_after_set[RISCV_MAX_VLENB] __aligned(64);
+
+static void guest_expect_pattern(const unsigned char *data,
+				 unsigned long vlenb, unsigned char pattern)
+{
+	unsigned long i;
+
+	for (i = 0; i < vlenb; i++)
+		GUEST_ASSERT_EQ(data[i], pattern);
+}
+
+static void guest_code(void)
+{
+	unsigned long i, vlenb;
+
+	csr_set(CSR_SSTATUS, SR_VS_INITIAL);
+	vlenb = csr_read(CSR_VLENB);
+	GUEST_ASSERT(vlenb && vlenb <= RISCV_MAX_VLENB);
+
+	for (i = 0; i < vlenb; i++)
+		guest_source[i] = GUEST_PATTERN;
+
+	vector_load_bare_ucall_store(guest_source, guest_after_get, vlenb);
+	guest_expect_pattern(guest_after_get, vlenb, GUEST_PATTERN);
+
+	vector_bare_ucall_store(guest_after_set, vlenb);
+	guest_expect_pattern(guest_after_set, vlenb, SET_PATTERN);
+	GUEST_DONE();
+}
+
+static void run_to_none(struct kvm_vcpu *vcpu)
+{
+	struct ucall uc;
+	u64 cmd;
+
+	vcpu_run(vcpu);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, UCALL_NONE);
+}
+
+static void run_to_done(struct kvm_vcpu *vcpu)
+{
+	struct ucall uc;
+	u64 cmd;
+
+	vcpu_run(vcpu);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, UCALL_DONE);
+}
+
+static int set_one_reg_buffer(struct kvm_vcpu *vcpu, u64 id, void *buffer)
+{
+	struct kvm_one_reg reg = {
+		.id = id,
+		.addr = (u64)buffer,
+	};
+
+	return __vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &reg);
+}
+
+static void expect_pattern(const unsigned char *data, unsigned long length,
+			   unsigned char pattern, const char *where)
+{
+	unsigned long i;
+
+	for (i = 0; i < length; i++)
+		TEST_ASSERT(data[i] == pattern,
+			    "%s byte %lu: got %#x, expected %#x",
+			    where, i, data[i], pattern);
+}
+
+int main(void)
+{
+	unsigned char get_buffer[RISCV_MAX_VLENB] __aligned(64) = {};
+	unsigned char set_buffer[RISCV_MAX_VLENB] __aligned(64);
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpu;
+	unsigned long vlenb;
+	u64 vlenb_id, v0_id, size;
+	int ret;
+
+	pin_self_to_any_cpu();
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	TEST_REQUIRE(__vcpu_has_isa_ext(vcpu, KVM_RISCV_ISA_EXT_V));
+
+	vm_init_vector_tables(vm);
+	vcpu_init_vector_tables(vcpu);
+
+	vlenb_id = KVM_REG_RISCV | KVM_REG_RISCV_VECTOR |
+		KVM_REG_SIZE_ULONG | KVM_REG_RISCV_VECTOR_CSR_REG(vlenb);
+	vlenb = vcpu_get_reg(vcpu, vlenb_id);
+	TEST_ASSERT(vlenb && vlenb <= RISCV_MAX_VLENB &&
+		    !(vlenb & (vlenb - 1)), "unsupported vlenb: %lu", vlenb);
+
+	size = (u64)__builtin_ctzl(vlenb) << KVM_REG_SIZE_SHIFT;
+	v0_id = KVM_REG_RISCV | KVM_REG_RISCV_VECTOR | size |
+		KVM_REG_RISCV_VECTOR_REG(0);
+
+	run_to_none(vcpu);
+	ret = __vcpu_get_reg(vcpu, v0_id, get_buffer);
+	TEST_ASSERT(!ret, "KVM_GET_ONE_REG(v0) failed: %d", ret);
+	expect_pattern(get_buffer, vlenb, GUEST_PATTERN, "GET v0");
+
+	run_to_none(vcpu);
+	memset(set_buffer, SET_PATTERN, vlenb);
+	ret = set_one_reg_buffer(vcpu, v0_id, set_buffer);
+	TEST_ASSERT(!ret, "KVM_SET_ONE_REG(v0) failed: %d", ret);
+
+	run_to_done(vcpu);
+	sync_global_from_guest(vm, guest_after_get);
+	sync_global_from_guest(vm, guest_after_set);
+	expect_pattern(guest_after_get, vlenb, GUEST_PATTERN,
+		       "guest after GET");
+	expect_pattern(guest_after_set, vlenb, SET_PATTERN,
+		       "guest after SET");
+
+	pr_info("Vector ONE_REG owner test passed (vlenb=%lu)\n", vlenb);
+	kvm_vm_free(vm);
+	return 0;
+}
diff --git a/tools/testing/selftests/kvm/riscv/vector_owner_test.h b/tools/testing/selftests/kvm/riscv/vector_owner_test.h
new file mode 100644
index 000000000..298f2b917
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/vector_owner_test.h
@@ -0,0 +1,85 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef SELFTEST_KVM_RISCV_VECTOR_OWNER_TEST_H
+#define SELFTEST_KVM_RISCV_VECTOR_OWNER_TEST_H
+
+#include "sbi.h"
+
+/*
+ * Keep the Vector access and the SBI exit in one asm block. Vector registers
+ * are caller-saved, so a C call between the access and exit could legally
+ * clobber v0 when the selftest is compiled for an RVV-capable target.
+ */
+static inline void vector_load_bare_ucall_store(const void *source,
+						void *destination,
+						unsigned long vlenb)
+{
+	asm volatile(".option push\n"
+		".option arch, +v\n"
+		"vsetvli zero, %[vlenb], e8, m1, ta, ma\n"
+		"vle8.v v0, (%[source])\n"
+		"li a0, 0\n"
+		"li a6, %[fid]\n"
+		"li a7, %[ext]\n"
+		"ecall\n"
+		"vsetvli zero, %[vlenb], e8, m1, ta, ma\n"
+		"vse8.v v0, (%[destination])\n"
+		".option pop\n"
+		:
+		: [source] "r" (source), [destination] "r" (destination),
+		  [vlenb] "r" (vlenb),
+		  [fid] "i" (KVM_RISCV_SELFTESTS_SBI_UCALL),
+		  [ext] "i" (KVM_RISCV_SELFTESTS_SBI_EXT)
+		: "a0", "a1", "a6", "a7", "memory");
+}
+
+static inline void vector_load_bare_ucall(const void *source,
+					  unsigned long vlenb)
+{
+	asm volatile(".option push\n"
+		".option arch, +v\n"
+		"vsetvli zero, %[vlenb], e8, m1, ta, ma\n"
+		"vle8.v v0, (%[source])\n"
+		"li a0, 0\n"
+		"li a6, %[fid]\n"
+		"li a7, %[ext]\n"
+		"ecall\n"
+		".option pop\n"
+		:
+		: [source] "r" (source), [vlenb] "r" (vlenb),
+		  [fid] "i" (KVM_RISCV_SELFTESTS_SBI_UCALL),
+		  [ext] "i" (KVM_RISCV_SELFTESTS_SBI_EXT)
+		: "a0", "a1", "a6", "a7", "memory");
+}
+
+static inline void vector_bare_ucall_store(void *destination,
+					   unsigned long vlenb)
+{
+	asm volatile(".option push\n"
+		".option arch, +v\n"
+		"li a0, 0\n"
+		"li a6, %[fid]\n"
+		"li a7, %[ext]\n"
+		"ecall\n"
+		"vsetvli zero, %[vlenb], e8, m1, ta, ma\n"
+		"vse8.v v0, (%[destination])\n"
+		".option pop\n"
+		:
+		: [destination] "r" (destination), [vlenb] "r" (vlenb),
+		  [fid] "i" (KVM_RISCV_SELFTESTS_SBI_UCALL),
+		  [ext] "i" (KVM_RISCV_SELFTESTS_SBI_EXT)
+		: "a0", "a1", "a6", "a7", "memory");
+}
+
+static inline void vector_store(void *destination, unsigned long vlenb)
+{
+	asm volatile(".option push\n"
+		".option arch, +v\n"
+		"vsetvli zero, %[vlenb], e8, m1, ta, ma\n"
+		"vse8.v v0, (%[destination])\n"
+		".option pop\n"
+		:
+		: [destination] "r" (destination), [vlenb] "r" (vlenb)
+		: "memory");
+}
+
+#endif /* SELFTEST_KVM_RISCV_VECTOR_OWNER_TEST_H */
-- 
2.43.0

