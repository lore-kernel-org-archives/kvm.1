Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652696;
	b=zLk4Fev3Z25XMxpuK2joRZevWG+YNgZfpempbNQvnfEIshydj8RGsnYUJoYJjg2ziuAF
	 NsAB8Cos36Dj0tvmTDeohsFNzhUBaQpYWCqMApVAWcw0O0qufU+4YBqLvp4N9Pksr1BHm
	 YUM+V5QH84iNtHHgmEijqOlUwvRJtil6r1sHyB8dwcHjNphCOz0E7u+Y4ct9qIHXxE3rG
	 6j8Uik9K7M6CY+ue11/GH+Z3XqnF3AxyzzTtGFvdfmMP4d8FuA8OLD7EUHddqpDgfm8Gm
	 +WItncUyLOJ2pGuldagJAL1hM2yzTc53UJXY/i+sQsQpRoct+av9+H+yPHygf8gsfQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652696;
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
	bh=Ma3FRyIKy34S8N0AGbzRioW8hL1xJqnYmFY8a3g1zBI=;
	b=gQPM2zMlDqppUlSZSgt4JApdAb2YpY47wsrE+h5MNZyRX5MzIwGEWzH8TCgSakwvkhBy
	 cKClB6i707vf23RpypelldQGPmTELtrA+9n8oXXkKBwO3JyQD+TO4ELOGD/6f8VwpmNAX
	 SHUZEb+yXNc4aHwbJHWeaQZ6UXHAZhqYmnrQhUdPGuFCIIGtz4ZvMMuAZVB7icTJi5tj1
	 1A8JZi+binsDl8Hbcci55qCat9zajvu9U/u5uPwMdD00vz1dRtSXwHussQDMlPNZJieTP
	 l97SyzOPfNK1ILPfxYoagxQZSzE6bMsNI7kw4EF5b4YGSsQn2Q6+yyG5oCjaj9A7QrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YuJXCkQG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.52
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012052.outbound.protection.outlook.com [52.103.66.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACBC606A31D;
	Mon,  7 Dec 2026 14:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YuJXCkQG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=glSw4/CETewAWmajkCpCdqY7WkeuiDXI6uxqu5saamxwpbvoxYZICJKXZdNuqXBRjIbScyh/CCjcBxgRI39HEsRz158sXRR0qRyV+xS9p6RUbQyBbFdmI+/gYrwiPHuRk8wi/0riU9ZPh8xF28Eh7YEB+G5jd14EnsvajXq2tLBurL2jJTgDKkz5dC29o6esmKShZ2Bkq6xWjl7NCPwqsGZmCuBdQ94Jj0d/vh9iUGRfI/B+D8+8HAODa/bWatH+hRgyVMwc9cchnqL/QIS/OLYCPsnP3iC38szTSu4bRoPlKZodvyCb9r3TSeZa9UkmSXNPfjTHynUK3H3EqwJpgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ma3FRyIKy34S8N0AGbzRioW8hL1xJqnYmFY8a3g1zBI=;
 b=lRfrPvOUp3k+jLDJZo2M8qAgs2H1bNbHZWgX7SCRYWVxumjQIPS9p09eWF1upGI4g/yD9Pb0AXpnCmwxbpT8/HJA7waSPvzBUjiyJwMHppc0g9IVX6MY5hnVP/+SVEq/sbESBJPE+vdjPjqEf9c9l9XIGiuq5yc4NRPApI26BWkdlcz+uDa1p0an5HjmYXA5F04lztjGYbQOq/Rg1eLT9h7X9LorwUcyvqvETXfEzVEX19mSQEOBWan0//KB91hbGz4smAL/nzJshkcDgYjzlUAp9Z10OLjqDo8XyOI0mt+A7GMntx2z54Ewpo8s/oo33gn0zKm4VB+5g5F/z9/F2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ma3FRyIKy34S8N0AGbzRioW8hL1xJqnYmFY8a3g1zBI=;
 b=YuJXCkQGgw4IPUXN2xRY2GALg71N139TjLQAgMyrZDuw8dsHbA+i9HBvEYNkcm5/tO/wLF23ht8DkQ6GZGwYBvD8h7+Y3HimdEsYcZWpoVGC0ox9N3ekglpNpiG5BFivbSySoWpsyljCV261e78y8s5OeCwtQ7ZFG5/1At8YajrYuSpu43+60kwJL54g3JgMmqLBnCge8w+ZQ9yfodK/AbiAH9KfPMJy5DE4jFTvhsIcaqUO+HETHLq82MN2C2L1NjQjO8KVFaAz7EF/8fagGdHDl8ay+TsBgbJwPJUvCPzF8pbsxC0YPBl2eLG6mWZp/iMJk6lsNasfyFw9nNx45Q==
Received: from OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 (2603:1096:604:31c::7) by OSQPR01MB6047.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Mon, 7 Dec 2026 14:11:30 +0000
Received: from OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 ([fe80::eff:b90b:51bc:7345]) by OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 ([fe80::eff:b90b:51bc:7345%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 14:11:30 +0000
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
Subject: [RFC PATCH v2 1/3] riscv: vector: Add a guest owner invalidation hook
Date: Mon, 7 Dec 2026 13:22:05 +0000
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
References: <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SE2P216CA0172.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2ca::17) To OSNPR01MB7388.apcprd01.prod.exchangelabs.com
 (2603:1096:604:31c::7)
Message-ID:
 <OSNPR01MB7388486553C04029BDD453E8C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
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
X-MS-TrafficTypeDiagnostic: OSNPR01MB7388:EE_|OSQPR01MB6047:EE_
X-MS-PublicTrafficType: Email
client-request-id: 17b5d324-bd5f-4fab-bf7c-ba7c97558d68
request-id: a36e6683-47f3-4ba8-b1e2-08df546bfd8b
X-MS-Office365-Filtering-Correlation-Id: a36e6683-47f3-4ba8-b1e2-08df546bfd8b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|41001999006|8060799015|19110799012|5072599009|15080799012|12121999013|24021099003|260925184616899003|25010399006|51005399006|3412199025|440099028|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?9HsIFI717qNBuX8H+EM+e7Rcm/Gb7T+tYDyWQOVk/h0fq40hBCPvTE71awVD?=
 =?us-ascii?Q?TYHSC0wXxDMml1j9T4n3mZoQL5m8+HD8ry5lbdWKqdijQpmZgTTdDxNmg5Ol?=
 =?us-ascii?Q?8lFvq9GkkMXW5h9uLizpYYc0AgD99GxHqqE7cV1Hubav1DyXoEahR+XtGme/?=
 =?us-ascii?Q?AzIg2/7eEnSdzs/JIC1MrT5CTkdvQ2z6PDKGv4hT5uPmicb5uPB5rqCQXUKC?=
 =?us-ascii?Q?qn0sZ2qogAO7UZLxu//UF+e8NyRO7J4DpRoEiwnh7YKhgUfUfc0889+86Rmg?=
 =?us-ascii?Q?3f7HZnEcjFvINeR0Dut/j0YhSkXV/nqteAMo3rMPNL/p6MDmWCPNyVBlfbKt?=
 =?us-ascii?Q?qfeWi8p9zdqqFjJuA76VFnHKKIDYHCnsnkZiFw+wb2ER4a5vYGt3vcX4hNNR?=
 =?us-ascii?Q?ZvAeJNCzh6g9mrhHEoHWGR00ZPQ6KMe+owxfKkHLWMSsvDqGYbuvSxoInBNZ?=
 =?us-ascii?Q?EDPWa/qiGkWY6FE44ZQluMEu4f3nATEag03DzRyeMX5vNnXIL+1QsqvKKWTN?=
 =?us-ascii?Q?Zqhb1QUuSu3U4Qyd9aoTMWpmWlKAo6hqwjArHt4oLVxLw6gttLOhWWQSNfWO?=
 =?us-ascii?Q?pMk2WSE92OJVMKqFlXc9wHpQEKQACpVC9qgXAJdV7PxSvWkg7bZ24bsoZufc?=
 =?us-ascii?Q?NQz+58WlhauRDYIPkG2CD09c+K/rNWn2SBA/lTpphFi5SE18AHdKYd8KmF/I?=
 =?us-ascii?Q?8/T25OWH7eBMl15gPmYgJE27Bca2yGpWwQnOUoNYz+ATPEGd7f+p1shdCCM+?=
 =?us-ascii?Q?dcvMPzQ9bYBb4Pjfndj91uoSH9ESM4+U3LHxdQl9Ufr6MO4z3nA9VJkS3eiS?=
 =?us-ascii?Q?ve4vib7u81BrfZgDGe1bZ0buuDYYZ36qmvgz42IwNmeoJTan5e14T2PR/vHR?=
 =?us-ascii?Q?OX2yQlKa0wTiv8z59y24pJB67VgXj2SUvdHg8eGAQqtwCfHaR710Vp/FG7za?=
 =?us-ascii?Q?UUkEOWgkpqa0mNh0cr5mJTWYEBx/YLe7X3bcZoEZRnXmAyq8bDEqAhmQOJcL?=
 =?us-ascii?Q?Bk4mxurGF5L5vJk0WODlJEzQfoP8BXO4kql+N6Jqh0Vygkata/sV67498ENu?=
 =?us-ascii?Q?Cfvqn9+4?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VWpCaZFetqyNwRQG6IwpnhrKdvnyAdKncNDgMx6eUYFru0IhIQwGX7mJ6jvB?=
 =?us-ascii?Q?pi+wNkAbFUWcz5kcTMCv6cABiEnM7e5FtMPqyrmepmdwzCIpzA1H9C6hkb2B?=
 =?us-ascii?Q?qGiavfA6qgNT6pVoyHTsBASzBkzQO3cqWsgxcOqjJVM8rxU8lEXOCimVBH6/?=
 =?us-ascii?Q?9RnNU1wQTb73TetyLNJ9siQN7/XONiusqgkuv1M7qsLNEx8WkEsCOSWTidNd?=
 =?us-ascii?Q?jmeeev3dVluH9FZuH9QrUKSJzUxW+rGg4/U6g5SAyy86G7aOvGoNnd/IhnfD?=
 =?us-ascii?Q?dMDQQVaRW2XTcrFA3pjjme1bwD4yn4hCZeA9dE0R0bzZT1mIDM9AwL0Pxq+h?=
 =?us-ascii?Q?UCLzixnho154C9DhhV5asP5yDHuK6gCD5VugCnOeihjv8JtGcIA8G00OKID5?=
 =?us-ascii?Q?zbhwvkY34FO0m5Imu4/98e3APiZB2rpP8zLo92kHbMRmx34PNLHJEe3BgHmH?=
 =?us-ascii?Q?1FdTcmyRyvmDM4h4i5vQRiO4OP5eZr274KhSwzce1Z2irzDwMSmzR9UkIznE?=
 =?us-ascii?Q?h+Gif1ks49/3f8NfBg3tbDlx1Ff7ptc/vxcfjzlvk0JVHpu5DWlaI58YizBE?=
 =?us-ascii?Q?XMDY2ni3vtlGuNw3MEJm7q7DV16orEDfflE0iu5gL0DId8+qaOO/6pcSx7yT?=
 =?us-ascii?Q?J4EAHdKuE5Sg+CZwNXF+IhbuLFhccM1G6dHlA7Fy4KlaWHaYait9XWzxADD4?=
 =?us-ascii?Q?mzqPqKFdqZJBT0gsRKkZcO+9rncEjPv8MtuKId6+1l5GqZIZ0rtQPje0GTRh?=
 =?us-ascii?Q?Htu6sis4K6DxzJM9UbaA/W+v0N1Ov6YBWkOTfPvOEA1LjbXWxI8IYjXe90E5?=
 =?us-ascii?Q?0gOUoKSz4ECTohNc1Bzh8xItJ9RkqGh1+OPOjKPJ9tBGSN+msyQ8WqUd/wxG?=
 =?us-ascii?Q?npGdIYtX4J7Rh0UMrG31upraDrp5bqVpzOs0HoxEh7DkVjmr+hKKO0Pn3Ss+?=
 =?us-ascii?Q?Va8wiUUV5lWxchArBIgZmZc5U0+pm/jMstuK0DPCGeCLV1Izy4tWeso0Y5FF?=
 =?us-ascii?Q?bhqHS/87tm1onpo43GQXJcSBi2E8y+yt4PZvNQdaPwK2ZKYJ0k4kYMaNpTvz?=
 =?us-ascii?Q?IzhEc/nTWA89y4VZeOormORH7+SBnSvrBkwghW2joVk5GgF/Im6nj3tuYr8h?=
 =?us-ascii?Q?Sxy7OErwPz+vyGAyddL2ZKGWR8NIzFEIxoL+Xoov9mCTtwYLdeUgvrqIVxWC?=
 =?us-ascii?Q?y5sTdEnsla6nltcn38O9B278Z8qNeveiyoGUJ/vAdbbDDMwFmVp9vPCGTBti?=
 =?us-ascii?Q?dwP+74LHENbNqfLK6XiXDccdYVHb/HcSzb5lbfARDBEu2UBrNLhoqz2djE8Q?=
 =?us-ascii?Q?8eIMW8Wb6reImIaRM+CcQ+wuD40XDgxThE+V0mhLeeMNuMphCG+oj1/RKFxm?=
 =?us-ascii?Q?22Yxge0GDwe60PIYtB+ubR935VGZ?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a36e6683-47f3-4ba8-b1e2-08df546bfd8b
X-MS-Exchange-CrossTenant-AuthSource: OSNPR01MB7388.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:11:30.7580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR01MB6047

From: Xiaochun Yu <yxcnew@outlook.com>

KVM can avoid restoring a guest Vector register file when it remains
resident on the same hart, but only if every generic Vector user
invalidates that ownership before touching the registers.

Add a single RCU-protected invalidation callback and guard its call sites
with a static key. Hook task save and restore, kernel Vector entry, and the
resume path for preemptible kernel Vector contexts. With no registered
consumer, the static key leaves the generic paths disabled.

Do not dispatch the callback from riscv_v_vstate_discard(). The user ecall
path reaches discard before RCU is watching, and a task can execute in
userspace with Vector enabled only after riscv_v_vstate_restore() has
already invalidated a resident guest owner.

Also establish RISCV_PREEMPT_V and enable VS before releasing the CPU
Vector context during the first preemptible kernel Vector entry. This
closes the scheduling and migration window between invalidating the owner
on one hart and using Vector on another.

This patch only establishes the invalidation boundary; it does not change
KVM behavior.

Development note: OpenAI Codex assisted with source analysis,
implementation drafting, test orchestration and changelog preparation.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Xiaochun Yu <yxcnew@outlook.com>
---
 arch/riscv/include/asm/vector.h        | 35 +++++++++++++++++++
 arch/riscv/kernel/kernel_mode_vector.c | 47 +++++++++++++++++++++++++-
 2 files changed, 81 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 3381a535a..36bf2b0fe 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -9,8 +9,16 @@
 #include <linux/types.h>
 #include <uapi/asm-generic/errno.h>
 
+enum riscv_v_invalidate_reason {
+	RISCV_V_INVALIDATE_TASK_SAVE,
+	RISCV_V_INVALIDATE_TASK_RESTORE,
+	RISCV_V_INVALIDATE_KERNEL_VECTOR,
+	RISCV_V_INVALIDATE_CPU_STATE,
+};
+
 #ifdef CONFIG_RISCV_ISA_V
 
+#include <linux/jump_label.h>
 #include <linux/stringify.h>
 #include <linux/sched.h>
 #include <linux/sched/task_stack.h>
@@ -52,6 +60,17 @@ void riscv_v_thread_free(struct task_struct *tsk);
 void __init riscv_v_setup_ctx_cache(void);
 void riscv_v_thread_alloc(struct task_struct *tsk);
 void __init update_regset_vector_info(unsigned long size);
+DECLARE_STATIC_KEY_FALSE(riscv_v_owner_invalidate_key);
+void __riscv_v_owner_invalidate(enum riscv_v_invalidate_reason reason);
+void kvm_riscv_register_vctx_invalidate(void (*func)(enum riscv_v_invalidate_reason reason));
+void kvm_riscv_unregister_vctx_invalidate(void);
+
+static __always_inline void
+riscv_v_owner_invalidate(enum riscv_v_invalidate_reason reason)
+{
+	if (static_branch_unlikely(&riscv_v_owner_invalidate_key))
+		__riscv_v_owner_invalidate(reason);
+}
 
 static inline u32 riscv_v_flags(void)
 {
@@ -303,6 +322,12 @@ static inline void __riscv_v_vstate_discard(void)
 static inline void riscv_v_vstate_discard(struct pt_regs *regs)
 {
 	if (riscv_v_vstate_query(regs)) {
+		/*
+		 * do_trap_ecall_u() reaches here before RCU is watching, so this
+		 * path cannot dispatch the owner callback. A task can execute in
+		 * userspace with Vector enabled only after riscv_v_vstate_restore()
+		 * has invalidated any resident guest owner.
+		 */
 		__riscv_v_vstate_discard();
 		__riscv_v_vstate_dirty(regs);
 	}
@@ -312,6 +337,7 @@ static inline void riscv_v_vstate_save(struct __riscv_v_ext_state *vstate,
 				       struct pt_regs *regs)
 {
 	if (__riscv_v_vstate_check(regs->status, DIRTY)) {
+		riscv_v_owner_invalidate(RISCV_V_INVALIDATE_TASK_SAVE);
 		__riscv_v_vstate_save(vstate, vstate->datap);
 		__riscv_v_vstate_clean(regs);
 	}
@@ -323,6 +349,7 @@ static inline void riscv_v_vstate_restore(struct __riscv_v_ext_state *vstate,
 	WARN_ON_ONCE(preemptible());
 
 	if (riscv_v_vstate_query(regs)) {
+		riscv_v_owner_invalidate(RISCV_V_INVALIDATE_TASK_RESTORE);
 		__riscv_v_vstate_restore(vstate, vstate->datap);
 		__riscv_v_vstate_clean(regs);
 	}
@@ -395,6 +422,13 @@ static inline void __switch_to_vector(struct task_struct *prev,
 	}
 
 	if (riscv_preempt_v_started(next)) {
+		/*
+		 * A preemptible kernel Vector user can be scheduled back after a
+		 * vCPU published a guest owner on this hart. Drop that owner before
+		 * the kernel context resumes or restores and overwrites the register
+		 * file.
+		 */
+		riscv_v_owner_invalidate(RISCV_V_INVALIDATE_KERNEL_VECTOR);
 		if (next->thread.riscv_v_flags & RISCV_PREEMPT_V_IN_SCHEDULE) {
 			next->thread.riscv_v_flags &= ~RISCV_PREEMPT_V_IN_SCHEDULE;
 			riscv_v_enable();
@@ -425,6 +459,7 @@ static inline bool riscv_v_vstate_ctrl_user_allowed(void) { return false; }
 #define riscv_v_vstate_discard(regs)		do {} while (0)
 #define riscv_v_vstate_save(vstate, regs)	do {} while (0)
 #define riscv_v_vstate_restore(vstate, regs)	do {} while (0)
+#define riscv_v_owner_invalidate(reason)	((void)(reason))
 #define __switch_to_vector(__prev, __next)	do {} while (0)
 #define riscv_v_vstate_off(regs)		do {} while (0)
 #define riscv_v_vstate_on(regs)			do {} while (0)
diff --git a/arch/riscv/kernel/kernel_mode_vector.c b/arch/riscv/kernel/kernel_mode_vector.c
index b9481a3e4..ab23c333b 100644
--- a/arch/riscv/kernel/kernel_mode_vector.c
+++ b/arch/riscv/kernel/kernel_mode_vector.c
@@ -22,6 +22,13 @@
 
 static void (* __rcu kvm_flush_vector_ctx_callback)(void);
 
+/*
+ * KVM may leave a guest Vector register file resident on a hart. Keep the
+ * generic Vector paths unchanged until KVM registers the invalidation hook.
+ */
+static void (* __rcu kvm_invalidate_vector_ctx_callback)(enum riscv_v_invalidate_reason reason);
+DEFINE_STATIC_KEY_FALSE(riscv_v_owner_invalidate_key);
+
 void kvm_riscv_register_vctx_callback(void (*func)(void))
 {
 	if (WARN_ON_ONCE(rcu_access_pointer(kvm_flush_vector_ctx_callback)))
@@ -38,6 +45,35 @@ void kvm_riscv_unregister_vctx_callback(void)
 }
 EXPORT_SYMBOL_GPL(kvm_riscv_unregister_vctx_callback);
 
+void kvm_riscv_register_vctx_invalidate(void (*func)(enum riscv_v_invalidate_reason reason))
+{
+	if (WARN_ON_ONCE(rcu_access_pointer(kvm_invalidate_vector_ctx_callback)))
+		return;
+
+	rcu_assign_pointer(kvm_invalidate_vector_ctx_callback, func);
+	static_branch_enable(&riscv_v_owner_invalidate_key);
+}
+EXPORT_SYMBOL_GPL(kvm_riscv_register_vctx_invalidate);
+
+void kvm_riscv_unregister_vctx_invalidate(void)
+{
+	static_branch_disable(&riscv_v_owner_invalidate_key);
+	rcu_assign_pointer(kvm_invalidate_vector_ctx_callback, NULL);
+	synchronize_rcu();
+}
+EXPORT_SYMBOL_GPL(kvm_riscv_unregister_vctx_invalidate);
+
+void __riscv_v_owner_invalidate(enum riscv_v_invalidate_reason reason)
+{
+	void (*invalidate_callback)(enum riscv_v_invalidate_reason reason);
+
+	rcu_read_lock();
+	invalidate_callback = rcu_dereference(kvm_invalidate_vector_ctx_callback);
+	if (invalidate_callback)
+		invalidate_callback(reason);
+	rcu_read_unlock();
+}
+
 
 static inline void riscv_v_start(u32 flags)
 {
@@ -106,6 +142,8 @@ static void __riscv_flush_vector_context(void)
 {
 	void (*vcpu_flush_v_callback)(void);
 
+	riscv_v_owner_invalidate(RISCV_V_INVALIDATE_KERNEL_VECTOR);
+
 	if (riscv_v_flags() & RISCV_V_VCPU_CTX) {
 		rcu_read_lock();
 		vcpu_flush_v_callback = rcu_dereference(kvm_flush_vector_ctx_callback);
@@ -181,8 +219,15 @@ static int riscv_v_start_kernel_context(void)
 	/* Transfer the ownership of V from user to kernel, then save */
 	get_cpu_vector_context();
 	__riscv_flush_vector_context();
-	put_cpu_vector_context();
+	/*
+	 * put_cpu_vector_context() can schedule. Start the preemptible Vector
+	 * context and turn VS on before releasing the CPU context so a switch
+	 * marks the state as IN_SCHEDULE instead of requesting a restore from
+	 * uninitialized kernel Vector memory.
+	 */
 	riscv_v_start(RISCV_PREEMPT_V);
+	riscv_v_enable();
+	put_cpu_vector_context();
 	return 0;
 }
 
-- 
2.43.0

