Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774925;
	b=nRkV6XAvxFHijwfHOQ/0hDou274mMuMGaGXD2flo2HAvko99biGRiQgr/nzoRk7D3OTU
	 2F8W9408lTKlTJsh8quNJCDkGZErAX9n8UYGiaCfHEu3whEsxGLgrq37FabcA/Nt7uq80
	 YMG2sENOs7qvA3YJFaphr6nt3b+C/3dn1hdXywlcR/H8U2ngBwPyedByxq+uqFf8+rXHx
	 kTLsJYeOAxHipdmdJKGtXWM3hCt2TrvLm+hJ/MADHVcJzwWIipC0C1yg+4N8Xq8dDGQEG
	 MYAJlbQDrox7n/CCIbvIjP2xsV4nDyKbfFsqtjCwXxJYh03v1yJ5pjKhvzW72ChWnMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774925;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7ggFRO8fU4AiJTLsCP9AumjmJDhotjqD1eA82NCWt3w=;
	b=bsG25kETgsB3pQ833urqc3xcbp0DGzjemselkPBsXbiE3tm2OwRIRsbyAxThyCbH8xWU
	 IRvCtYQsJ52RegQ/ssNIuU4a1ydzfuCqN5oi6PxyZOofYbXfdGssFi7WnS3OvE+LgDs9O
	 tCA1LaUqFlITizDnNgzMU2c1TgDtcOynTyqoEte3pGRhrokYAnlmSrVWNQoLSy2guXQbm
	 f84dSuA5yoVPVdL3Ms/AD25prus5eYTtwWISnZgXgrv67L0qmaVHsf5/JZi6JAdDFmRql
	 HliKtNkLPRiq9P8DuKHL/937i/77+1jnRAL/Kg055+xb5GrcMZYtsoThMwSwDrjSZdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p4fUwQAj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.8
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010008.outbound.protection.outlook.com [52.101.46.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF5C606A336;
	Wed,  9 Dec 2026 00:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF5C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p4fUwQAj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qPybIiS5sUE6fgqZ1rLliMR5WCp+SNDjFHM/K8RF7TwSTx41w33wxqCV05Pn2TPCBcAmHgXpakpNTocr2lyRzBhxBAufcQQHDlJ77d7xIshPuVBmsKMA27kT9adiVhqp2i7/ePqaOhZNcoMaUA0yor7JrSDocMhhPfWa2anlHVxmiu5FEIKKJeyapqIYt9UC1p1bfusng+P5osnM0tnejHgXqPzvH78/tQSF8tTHtOIVwwydHEE8ZgQOIbxmZLM8aH9LfRvevnGi4xEQkxEeKCFqtJikho0ES3rlngDn5vK3uTmRP3UnUBKJCmcYeE4MWaYek3PfabLAomXSXTBWiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ggFRO8fU4AiJTLsCP9AumjmJDhotjqD1eA82NCWt3w=;
 b=nl9KTqWYSyH2D5EhyoXQr1dGEmioDJKB+geuA6DRixJhhD79FO+0gCV3B/Nqu2YU6169+qwU9FhuiO/4UV6TDhA6zAaKpK651LdCHNJKD0U2ML2RQ5dktOqZPBfH8adcx094Pvy8UuMaiT2/dBfc9wHVEobX0D7wpf8wRe1aUS+DLYB/D5kKzK81XC4w1lP5MlRcf1XzQObAsGnPA2Vj+lF8KMZnPRl7zMoBpqM8Ul1PVXpSetY36x4J9JoiPl4B6o+pFnReyxB00vf+bQT7s0GPjoNshh8Zf/nx33+Q4pq5V4CEfGJztr2Pe83bJ28SOEME0Cf5Ye4M438CQu+zqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ggFRO8fU4AiJTLsCP9AumjmJDhotjqD1eA82NCWt3w=;
 b=p4fUwQAjhAWMpsGqbTVIxvo5Nj5OzxTEhgBNjpxBXHODKoUsRrHmxdQPdpAtTvzB7IUcLK8O+lSVTRV1WbRbI73X6K+1hdxHJbHcJB3w+6bOg1EN7D6Y4Ufm+2VXTIy29lleR/JS9VRsm+n9IqDrj2HAJExZdS4/Vieb+RH69JE=
Received: from BL1PR13CA0245.namprd13.prod.outlook.com (2603:10b6:208:2ba::10)
 by SJ2PR12MB7941.namprd12.prod.outlook.com (2603:10b6:a03:4d3::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 00:08:37 +0000
Received: from BN3PEPF00022BBD.namprd04.prod.outlook.com
 (2603:10b6:208:2ba:cafe::ad) by BL1PR13CA0245.outlook.office365.com
 (2603:10b6:208:2ba::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 00:08:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BBD.mail.protection.outlook.com (10.167.248.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 00:08:36 +0000
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 18:08:36 -0600
Date: Tue, 8 Dec 2026 18:08:17 -0600
From: Michael Roth <michael.roth@amd.com>
To: Sean Christopherson <seanjc@google.com>
CC: Yosry Ahmed <yosry@kernel.org>, Jim Mattson <jmattson@google.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
	<thomas.lendacky@amd.com>, <kraxel@redhat.com>, <joerg.roedel@amd.com>
Subject: Re: [PATCH v3 1/2] KVM: x86: Check EFER validity on KVM_SET_SREGS*
Message-ID: <pg5doltrdhj45rsp2m4s6dnxjar4cz4i2yw2zsx5zxlkbhbrbo@pcxyzlxpjmru>
References: <20260713180153.2728382-1-yosry@kernel.org>
 <20260713180153.2728382-2-yosry@kernel.org>
 <CALMp9eRhWq+MXj8zax8hS48eZVE031kctfa=SC1ngT31iBtC5w@mail.gmail.com>
 <CAO9r8zPe0ONLFaL+ZLM4qs=8EeUzd+Gn+vzsOxryga3SsK4e7w@mail.gmail.com>
 <CAO9r8zOrCMqBSnxqxnqj1M1Mmr5wMU0H9uVeNuOYKLwhvQA0Sg@mail.gmail.com>
 <ampnK2k6oL79wCzV@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ampnK2k6oL79wCzV@google.com>
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBD:EE_|SJ2PR12MB7941:EE_
X-MS-Office365-Filtering-Correlation-Id: 5af305bb-a8db-4182-9146-08df5588922a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|30052699003|376014|23010399003|82310400026|1800799024|261022075727099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261028144727099003|11063799006|261022105027099003|10067099003|261021121427099003|22082099003|4143699003|18002099003|27256017;
X-Microsoft-Antispam-Message-Info:
	WXQT/6qCW4TBG8Mg3S/hOwXBX2eAffDFuCPbd18jNMEQh+gbsZvId+zP52uqA8E8PYGEiAZ4Stk2brX5cesPwUTqvpwi00QDrQu2MQs7n/45Gsz8HilZp3mEj8Ywaby5w5RDGeYNDpK0CqHtYsn5Szf5vPvN9hRNUA539n2Dh8K3q/W6RrarCsvCw4Aw72Ax4DPRIudL4j0KbDBHevkHJ9hH2TIUdF/xegc3HVhw338yLAjIKPrLrF176YG8ozsyo3ds0zG7Pd1O1nh02S+k+tYqcMOl7IBiPH0ykz0I0TuEhaOWI7deCHsEJkQHnhr2P0U9xvnh0ESUrLVnN1UIurN5vsWlhFzXnKg+KOkrhsiTi+5QDZCO81EMClmURsWlnD0zIeig2b3Rnop8090EfBWDobMdorM/sYaf4XpilMzWy2oSdmcBhIifd3O6GqpmXMxy/sQdaJhjv8YDQhzt0z3I2jOoZUD/1Kc7Xogsr+X/8Yke5o3z0q4HDtCez8Slp99hZ2DPkFvhxNrMyWOQXJa6cm77ixA4C+nw+TJ2xtGDirG1UumE6CeguXyqnT87VqR0gZJzmrHvcLIiTbOtvmbghQ5aYZQffoduZBkc5KwUaXGf2Q961Ev0IQ4eQa6+K23I4NJO2UZGAFwERZgeDpK4XmAr4X2zPTGLdaEF1h8dU8lGPRV/M9VqP0MkEK9UI9f5QNL4kZCivs4W5c1MH3bamP0xYsiFYRr7KJEbnZ8uDXyfQXUxUZv2MZ+t9fZg
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(30052699003)(376014)(23010399003)(82310400026)(1800799024)(261022075727099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(11063799006)(261022105027099003)(10067099003)(261021121427099003)(22082099003)(4143699003)(18002099003)(27256017);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KMqxR53lRDvmClapSb0Ei3EIfL0pRM7Pw8Q0hNcRRBFnVo5Sdb91azfIgK1aZfrTKniaraVqjx2lPFSL2p4BwIrRIkoyM51qCs8UxzlFh31R3DK16iX/46H5I4KKD5u45yB2eCFElE5MMG2P1IKnXOvr0xz/+Lf7H5Gffb52RqjNetXtXh3aqwIquTSxTq1/FmUbzq1I8V5GLZ1mQf+ulEOSiVubkrQPEnPKVzFzqLSsjjCGMThTXfROLWnOCnx0dnGXc9qUFpmkrfEdRZjLadj97/yLBTYWIyWqe3/YqMSZTng5ryEHNMYduGKNbg0AeDpWP5HCjcW7ZULKwsqpAQebwfL/B29IYid+eHgyrmL11YHc1rF2J10ij1BjaI9+z6R7qIU/OA6ZU3NfSsyrlClECKyDXnFiaKqjFDeKtIZZu5aTamsBNXFNU4dBmWta
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:08:36.5638
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5af305bb-a8db-4182-9146-08df5588922a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBD.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7941

On Wed, Jul 29, 2026 at 01:48:43PM -0700, Sean Christopherson wrote:
> On Wed, Jul 29, 2026, Yosry Ahmed wrote:
> > On Wed, Jul 29, 2026 at 9:52 AM Yosry Ahmed <yosry@kernel.org> wrote:
> > >
> > > On Tue, Jul 28, 2026 at 9:53 PM Jim Mattson <jmattson@google.com> wrote:
> > > >
> > > > On Mon, Jul 13, 2026 at 11:04 AM Yosry Ahmed <yosry@kernel.org> wrote:
> > > > >
> > > > > When handling userspace SREGS writes, check the validity of EFER (i.e.
> > > > > allowed bits) before writing the new value of EFER through the
> > > > > per-vendor set_efer callbacks. This prevents userspace from writing
> > > > > bogus values (e.g. EFER.SVME=1 with nested=0).
> > > > >
> > > > > Note: on KVM_SET_MSRS, KVM only checks EFER validity in terms of KVM
> > > > > caps, not guest caps, so it is possible to set EFER bits that are
> > > > > supported by KVM but not by the guest CPUID. Potentially allowing
> > > > > userspace to set msrs before CPUID.
> > > > >
> > > > > However, for KVM_SET_SREGS*, check the validity of the set bits against
> > > > > both KVM and guest caps. This is consistent with other validity checks
> > > > > (e.g. for CR4) that check validity against guest caps, which already
> > > > > imposes the need to set CPUID before SREGS.
> > > >
> > > > Where is the requirement to set CPUID before SREGS documented, aside
> > > > from this commit message?
> 
> It's not, because it's not a true requirement.  And for me, this isn't about
> whether or not KVM has a documented rule, it's about how likely it is that this
> change will break userspace.  And for that, Yosry's statement is perfect: the
> risk of breaking userspace is tiny, because unless userspace is getting creative,
> it already needs to set CPUID before loading SREGS.

Unfortunately, this sort of breaks userspace when using IGVM files for SNP
guests, because IGVM by design is intended to produce the same measurements
as what KVM/firmware will produce, and since all SVM guests require SVME,
it encodes that into the IGVM file, which will generally result in those
bits getting passed on to KVM via KVM_SET_SREGS. For SNP, we don't
support nested virt, so the CPUID is purposely not set, and that results
QEMU failing on kernels that contain this patch.

So on the userspace side our options are to:

a) Keep the bits unset in the IGVM files, and update expected measurements to
   assume it will be set by the hypervisor instead. This will require
   updates to a number of projects.
b) Keep the IGVM as-is so the expected measurements can be produced the
   same way they are today, but update VMMs to ignore/mask the EFER.SVME
   value and let KVM handle it internally

I'm not sure we can avoid the userspace changes since this is out in the
wild, but since it is tagged for stable would it be worth introducing a
follow-up patch on the kernel side to whitelist the SNP case, since it
isn't really an invalid usage of EFER.SVME=1? That would reduce the
chances of other VMMs/projects running into similar issues.

Thanks,

Mike
