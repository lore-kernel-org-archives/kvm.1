Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650830;
	b=lEqQ80pvyg0E9BygqvQDsnaxie2ZHM+S0aGWU893veM2+s07Y4WS4PtkYA1JhaQVaDHh
	 YqA8HuWxcj5sxpN3mecW7EyseP7RAgstHbFtt8DsgP33F22+ppjQHSE0/zsKqhS2fqT/q
	 MCY+v1c7VP0279h25hpmDdnicZMfwrnR2Krzb0XMQ+PFfbN4c/D1lEhOYZl22fD3jr1HW
	 nNZWXULRaGpAH9JMYZXOYO+1F3bANgSry9JY+a/Qcaep79iU8thbqDV1UbsrxRZbKXv+e
	 XzKgr7LTjFFLEeG1UV0LwxoIVFUaDIDN5Pt8uHFldkUPI9i2hsehkdrnuEVsBcNsYqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650830;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:Message-ID:MIME-Version:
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
	bh=om9Y/qwRpap+kmVW3a3VDLf7VPnGl1hP1f6CZc0tq5Y=;
	b=x4MzPiKRSxG+LUHCbJ3AS8NZQRF/hSxBBxJWyM6GCsl03/+KrG4pDzrBWd25uulPiVZi
	 GmeCFjczYctkxC9kka4IRgVBX4xB+h8fG+yfpIhRKxoDRKaaHHUunWkiDPBiOEvUWJ142
	 /NpYBAlnkTQUyrBXTuI4fvZkUyJc9fc4om3l7pyuzmA4SRJRycTQvICdfsrjkFbd4/+6O
	 1IZvRrYD6WYQYWU0mc66I4Qz2l4k8PsTpEtnPgKPLqb3BYbCwLdZVfzIyco13PxzUHxZi
	 yePzZMgKMcDvXZYGcWJ8G4XLBE0Tq1TVSl07lZyiiLU058eCMtvoRpZaxlLhVfU1Bfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mTL3+lcu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.55
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012055.outbound.protection.outlook.com [52.103.66.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55799606A691;
	Mon,  7 Dec 2026 13:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55799606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mTL3+lcu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gY8mNvjN7pTQgiI2KoklOgRm5/qvAfoKD5wTJQpPHZGqQhl1T4VoV0hYhRTC+bBqrSV5wupOyjYB7MNE/CQ85FCIhkihfNreHmfrkN4+lrbCVDlZQ14ZTP2bITa9p6dPju6bRd1v9OFJBoFr4y488T5MS3tk41aZ0CpA0Vl1cqrRszngAstwiSWfhUkKP+1klze+OABwy/V1REaxINfxiqC8bwyuUZ5G82Zz6rfip+4Kejmstc68Onjnthi23XmIWNMTuFUq/7ffEMRJ6TwHsBk7M3oXjvTF5XMBw6zr6s6cjBonKRx+y4R+ONN+4w/gw74A72DmC4lk9is4v3KExw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=om9Y/qwRpap+kmVW3a3VDLf7VPnGl1hP1f6CZc0tq5Y=;
 b=P2EEZq3AD0gX3gRtR2A/wd8kpgFuy8VWf3cnVAXwdwKW5M83qzo3dwp3mHKGr6tlmlkRKJw7uq0OBiwIfa7zKcXNqVwSj+lN2NeSfUFGBFJtPu4yHp5GwQNpQh405eHkX0wfZPbA4PnR/W6HjvMrh1S4FjkRlJ+O8OZAWeXMMGrkskyXe9i+vDa0r/AAsdNy6yedYtg1gTOM5rirXOEs7M0hogOW8XkVeN40Hb9b/PCSgSqRJNTNURDXOcLr21etPGw6AvKpcTo1E2X2eIGmHMIOz/JVbfROQhVemh8beciOjMUZWZXFcmulBj1w6dvTVq9/6dnpHE5VPSxyinniqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=om9Y/qwRpap+kmVW3a3VDLf7VPnGl1hP1f6CZc0tq5Y=;
 b=mTL3+lcuD20KfXRwWZaiMMU7P8XzIei9LeSeHnu/Udsuqn4VZQFWxqVv6fISOkmiknubBRStb4BNR65Y/2ajnOu9M83J5Qz2LOCNOAxWBDMcipsfnJ9zlKfOOZL9NLv/cQANIHNkT4HATDHWJxpbM6+Qq9/HQprcIeYz5YxYpHgh/01njMCRyGu6FHqbxXxhPstQOGVkakmGBNV25NpGWqb+4REDT+pyyRMnnnX96TvwCw5D/P9TjQETKwYeMrZc3AuWbppq6d+7RNqmZpi3l8Qn1evYPXirAUHybUN1LpovH7IqLq6FFqtc/zLFAMDrEBjx86ESo4siSO4BtGVf+g==
Received: from OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 (2603:1096:604:31c::7) by OSQPR01MB7799.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Mon, 7 Dec 2026 13:40:23 +0000
Received: from OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 ([fe80::eff:b90b:51bc:7345]) by OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 ([fe80::eff:b90b:51bc:7345%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 13:40:23 +0000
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
Subject: [RFC PATCH v2 0/3] RISC-V: KVM: Preserve resident guest Vector state
Date: Mon, 7 Dec 2026 13:22:04 +0000
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0200.apcprd04.prod.outlook.com
 (2603:1096:4:187::15) To OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 (2603:1096:604:31c::7)
Message-ID:
 <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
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
X-MS-TrafficTypeDiagnostic: OSNPR01MB7388:EE_|OSQPR01MB7799:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1241e1aa-5b3f-4291-945f-0a815c8a3eda
request-id: 15c1752a-a91f-4e33-6b6d-08df5467a462
X-MS-Office365-Filtering-Correlation-Id: 15c1752a-a91f-4e33-6b6d-08df5467a462
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5072599009|51005399006|5062599005|23021999003|15080799012|24021099003|19110799012|8060799015|260925184616899003|25010399006|440099028|4302099013|3412199025|56899033|12091999003|10035399007|40105399003|1602099012|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?wFXb1MNQ2qfMZIRg10TYTuxRwKNrUXygRzyxctzR/JWzl4+c0kDKsp1ALM+C?=
 =?us-ascii?Q?+T+ko30OPJ52FMlLNjLM2z8GkqZqmeT7/AS5l592ymxX3EQLMW68SqWrZd1F?=
 =?us-ascii?Q?tlG9890imgjDpma6eGTS3B+mpB08oLsvtaYl3/IweyoAK4eX85N147Yk57Vv?=
 =?us-ascii?Q?or6f62vKEAbhCBAjhCkH2rrOXsnkBUibZemOHYXCtJBuinzY86sra6uW8Aeo?=
 =?us-ascii?Q?kD9prvdzT68u0s6BricFd1zJ3e4TE0es1ejV/hfJqmQMYzM2ONXZP5AUsAbK?=
 =?us-ascii?Q?gujnUi1Fb1340d6iOV3iDYJmARRFrNyVx5JbmwbqJFgdZQmUPM0qA8/m7jyv?=
 =?us-ascii?Q?VU6UgzGf2OLPLcS5Y4DDKev7S2bTV1CI4d5QWKI/Uv97+KjHb0OstcO/m8Ts?=
 =?us-ascii?Q?hGIkQhtl77fV9vu4IYWE/2zwQMRt68qTWmzRMRBfqvx8RtVzcmWYpzL5P73H?=
 =?us-ascii?Q?nLPHBKtkYbhCbaF6+oTC+SEjj7yDOVBERpiCCJz9E+vOqqB8TV5uHWmne8Dd?=
 =?us-ascii?Q?Dro+bZplKxg0/JWUhoWZR5cLA9gQSHDQvG8UlOPpW3RnWHVI0ZjC1DbvrOyp?=
 =?us-ascii?Q?+Dh9BV3q9s2SyMrYnTlDq9ArVrN9w3dRSe/Z2wz+3WDJAhKLdoKZb8LlKgr+?=
 =?us-ascii?Q?aTotk5ZlyDTqHHNCB4MU6gSfibvxZwArO1San9gZwrZLF0k3EraD15mb8TX+?=
 =?us-ascii?Q?cSmLp4Wtu9hY4h329yBw1L1yRp0NomYQ7ETfIftm0Km/Pm2tAkwhCDmuf3Cw?=
 =?us-ascii?Q?HIDdkarxX/KtaubQUXDs80bKkSrJi8NZy14R2MWiBH+ydRNEtO0BlQ9/xN2x?=
 =?us-ascii?Q?36dNzfzvxdkg/LcgQoe2KIAk28Mtg6JTtyE+Jr/z5REv6340OLsz7o/Giur8?=
 =?us-ascii?Q?T2cHYEcZ3sVRpYLx+89ucMeWFbxKilpX+oM0DKY7IBzbfIw4vuOMJcEbqitp?=
 =?us-ascii?Q?R4HFGrY9s4CwTXYC/nt7mXWxXED7v09xSTkKx31L0DJhU4GON8EZT3utRYvk?=
 =?us-ascii?Q?Frk8nC2ZLXkAEWNrHVGgM3MaACBtIGqvHPzfvrU625lZ9JdV1iQLR9RAynHk?=
 =?us-ascii?Q?R1405GEyCsJwtj+bfcPk/S//rsFEN8xR+NE5BCiXI5gqAIwEU2U=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5VlHMHaleTr9abZclW6RxMk9htSiY4J+g8Ryrqbx4LZCGtRygf5KnlfBVyaV?=
 =?us-ascii?Q?MXNWbUnVHspLHu8VKhSm8th0sUzeGJo9E4lZCf7q+psEkbc2xEm8FzCPuSrh?=
 =?us-ascii?Q?p5BDqaEpJMlE1qGBWD39vuMVtLCXsMLb7yqbbuXNnpwOFmm8ssNahyhJEO5i?=
 =?us-ascii?Q?GEcS/1PlOk9k/+myX+juQB6jftrP/vBaPNmOp/IyMmCeJSoNjZycJ44Uwxn+?=
 =?us-ascii?Q?S1vK7r9Lz4k6iA5WRGL2fQaoqEmHIy4/ptGiNa3M7+vIk8Xu1dQCuMIIfVMw?=
 =?us-ascii?Q?UOJfb+Cy4OEx5C7/GulazrIa8H6uY+Yp2AXAKnMTMiN9LWaTphoKHdJe/wIm?=
 =?us-ascii?Q?jnePMtAMzlHO83oXjChyelrluV9SKjaYMS6gCsSgWOyJUOpEf6XTucFhUise?=
 =?us-ascii?Q?wNzon11UNYpSkdH0+YrTBMDQ2Gc77K/+uLnZUNNyKfCYDpWOsCCujnb5E7Bv?=
 =?us-ascii?Q?KfyX3cwjvpnlzRPzIWzfWDEG5gObqrUtd81hf0ZYuy3Qom3oXwKekMJ/cfdM?=
 =?us-ascii?Q?uqoUHQS9zCW41WuqRjD0ZKjli1rgJWl/BJddBtmh6ru/qyBRCjqwwzeIl+2f?=
 =?us-ascii?Q?NLoeXYz4JPIU7RrvAyF178SJ3UrQA7w84mr7RerLwh3X0kTuP2h2Rvrf/1Rj?=
 =?us-ascii?Q?lV1i+XM1cqWzo+xbj24Yg+h7x19Dq7wvCT5S7eyE/ZBMc/S23RYBFI6Ilb3o?=
 =?us-ascii?Q?nw+V+80U8EtZIa4HV0kRLzrX3GUvCiHf+GL4W1oGUNrGLm6zf45Zo90u39Dl?=
 =?us-ascii?Q?UKtK8tfKOPOExOoEWsMSHksiCvFG8EhjLpFziILjsVtoD/Q2BIeCqzwAl5PE?=
 =?us-ascii?Q?8nJ/4mZhbmnZ64y3aK1wVAI7/cNg+mjyspV5EKhII4zHq5KdPsCQ/FSrOPAr?=
 =?us-ascii?Q?na9ZYeL/Z4phlbiDB1B2AgadFq1DQ4hIxWXV4nQRhCGUkRWnAc7f/aBChWev?=
 =?us-ascii?Q?H1KReHmMDXYapE2azclgQQc0ZMFCeMMPGEx7aVFlIEJW7tJRgp7NubILanQl?=
 =?us-ascii?Q?5jAkLyH025RRxWXFkEJA5b673dBB/tHfO4nJz+P/QoR/fpWb+EVrXzBwun+0?=
 =?us-ascii?Q?bQug0X1zoypbol40Qk2mFMbfBrYY2fKzBlqi2cwPtdumwhxDZR1kihZHSzzU?=
 =?us-ascii?Q?Vuz1/TuKTbF+QXtUGWJN2Fise1coc811en3o/PQBOgvLZULvplvyGPDXMxdF?=
 =?us-ascii?Q?hO8TBGu2iDCO040OHUATLECstb4ClnboYoMkj/HeR9Nm5OxPA6evW3HNZCIc?=
 =?us-ascii?Q?YuskHTOPa7Zw9rXTwRbfKn1sBavrsJQNPqf9MeiJ1di5Lu/zYb6LUgiklPfU?=
 =?us-ascii?Q?a0JfbNA0BiQrN41y3YMeFv9PnHBYVdNS3xtumHrESFDwUWFHbOGqtCXNn5IF?=
 =?us-ascii?Q?Xn/C9bvXgtcGIJ2JlpfzAZS+pKAR?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15c1752a-a91f-4e33-6b6d-08df5467a462
X-MS-Exchange-CrossTenant-AuthSource: OSNPR01MB7388.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:40:23.1485
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR01MB7799

From: Xiaochun Yu <yxcnew@outlook.com>

kvm_arch_vcpu_put() saves the guest Vector state and restores the host
register file. A later vCPU load on the same hart saves the host again and
requests a full guest restore, even when no host user touched the Vector
data registers in between.

This RFC keeps the guest Vector register file resident across a vCPU
put/load pair when it is safe to do so. A matching load restores only the
control CSRs; all uncertain cases retain the existing full-restore path.

The series is intentionally conservative:

- every dirty vCPU put still saves the guest state, so guest memory remains
  authoritative for migration and userspace access;
- a per-hart owner records an opaque vCPU identity, an allocation cookie and
  a state generation, without retaining a dereferenceable vCPU pointer;
- task Vector save/restore, kernel-mode Vector use, preemptible kernel Vector
  task resume and CPU state changes invalidate a resident guest before the
  registers can be reused;
- reset, dirty saves and KVM_SET_ONE_REG advance the generation;
- KVM_SET_ONE_REG advances the generation before copy_from_user(), because a
  partial copy can modify the destination and still return EFAULT;
- the optimization is guarded by a read-only module parameter and defaults to
  disabled. The generic invalidation sites are guarded by a static key.

Patch 1 establishes the generic invalidation boundary without changing KVM
behavior. Patch 2 adds the owner tracking, CSR-only restore and tracepoints.
Patch 3 adds focused lifetime, ONE_REG and partial-fault regression tests.

Validation on Torvalds master 19cc08c1a6a6:

- CONFIG_RISCV_ISA_V=y, CONFIG_RISCV_ISA_V_PREEMPTIVE=y and CONFIG_KVM=m:
  full Image and arch/riscv/kvm/kvm.ko build;
- CONFIG_RISCV_ISA_V=n and CONFIG_KVM=m: all RISC-V KVM objects and kvm.o
  build from a clean output directory;
- all three RISC-V KVM selftests cross-compile;
- lifetime, ONE_REG and partial-fault tests pass once each with the fast path
  disabled and enabled;
- host RVV passes after the fast path is enabled;
- nested KVM reports enabled=true and present=true, and RVV passes 3/3;
- the nested smoke trace records 3435/3435 entries, six full restores, 851
  CSR-only restores and 852 owner hits, with no trace-buffer overwrite;
- no emergency, alert, critical, error, RCU, warning, oops or call-trace output
  was present in the L1 dmesg checks.

In a controlled A/B run of the same RVV correctness workload, both modes
passed 30/30 iterations. With the fast path disabled, all 2194 restore events
were full register-file restores. With it enabled, six restores were full and
1948 used the CSR-only path, reducing full restore events by 99.7265%. At
VLEN=256, those 1948 CSR-only events correspond to 1.90234375 MiB of v0-v31
architectural state that did not need to be reloaded.

These are event-count and architectural-work proxies collected in the nested
QEMU/KVM test environment. They are not cache or DRAM traffic measurements,
and are not presented as an execution-time speedup. Absolute latency and
end-to-end performance still require RISC-V Vector hardware.

Previous RFC:

  https://lore.kernel.org/r/OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com/

Development note: OpenAI Codex was used in an extended interactive session to
assist with source analysis, implementation and selftest drafting, experiment
orchestration, patch review and changelog preparation. The build and runtime
results above were collected from the stated test environment rather than
inferred by the model.

Changes in v2:

- do not invoke the invalidation callback from riscv_v_vstate_discard(), which
  can run before RCU is watching on the user ecall path;
- close a scheduling and migration window during the first preemptible kernel
  Vector entry by retaining the CPU Vector context until VS is enabled;
- document kvm.vector_owner_fastpath;
- keep each selftest Vector access and bare SBI exit in one inline assembly
  block so a C call cannot clobber caller-saved v0;
- retain a keeper VM in the lifetime test so last-VM teardown cannot erase the
  per-hart state that the test is intended to exercise;
- use common selftest helpers and add focused regression coverage for the
  corrected boundaries;
- rebase onto current Torvalds master; the separately posted no-Vector build
  fix is now present in the base and no longer a prerequisite of this series.

Feedback is especially welcome on whether the generic invalidation callback is
an acceptable RISC-V Vector/KVM boundary, whether the default-off module
parameter is useful for the first version, and whether the behavior patch
should be split further after the interface direction is agreed.

Xiaochun Yu (3):
  riscv: vector: Add a guest owner invalidation hook
  RISC-V: KVM: Preserve guest Vector state across vCPU put/load
  KVM: riscv: selftests: Add Vector owner regression tests

 .../admin-guide/kernel-parameters.txt         |   6 +
 arch/riscv/include/asm/kvm_host.h             |   4 +
 arch/riscv/include/asm/kvm_vcpu_vector.h      |  54 +++-
 arch/riscv/include/asm/processor.h            |   1 +
 arch/riscv/include/asm/vector.h               |  35 +++
 arch/riscv/kernel/kernel_mode_vector.c        |  47 +++-
 arch/riscv/kvm/trace.h                        |  97 +++++++
 arch/riscv/kvm/vcpu.c                         |  54 +++-
 arch/riscv/kvm/vcpu_vector.c                  | 248 +++++++++++++++++-
 tools/testing/selftests/kvm/Makefile.kvm      |   3 +
 .../kvm/riscv/vector_owner_fault_test.c       | 110 ++++++++
 .../kvm/riscv/vector_owner_lifetime_test.c    |  94 +++++++
 .../kvm/riscv/vector_owner_onereg_test.c      | 145 ++++++++++
 .../selftests/kvm/riscv/vector_owner_test.h   |  85 ++++++
 14 files changed, 958 insertions(+), 25 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_fault_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_lifetime_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_onereg_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_test.h


base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0

