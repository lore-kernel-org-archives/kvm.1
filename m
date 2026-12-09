Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830635;
	b=jVyMchBwR5wsierMsu9qC0zOrh850GB3AQ1204HGrsYPUQSwWxcNH/I9nrKivCH1YxjV
	 4KDJBjPFea1e2KWzdqEU3EpjThCEk3nT7xsyeAWsgN+C6kLNv1VUwgc8+eBvWYb6JFV75
	 z4C71yU+vRFlNAzYZaarGsjuDBJ3RfptWXb9nKxfZ9o3hXcnzm6uGX7hHFiodVXfVte1r
	 X5TxrS9oHPOUjuZ/x/9iB1EbZOXnQptlQtit6SK6Zujb7YYQtKj1Op1tGKp85Bmu7phIe
	 J5A3tC1wziVUGWVLzawODlp0w/BQT9T9Iijp4FZTuBd2dvE3y0km945YRrgqmeiCExQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830635;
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
	bh=szoeZHER+JPqlZzGU+dAcdAQeFDkGR1l8go84wG55XY=;
	b=tRMoJwFY11uhvzbvFJlwqWfrzHaU8HRo/CLtS1QJVwvdpsTnjDqjDTS1RP1+641NOoQW
	 YP3dP+yh2ctqN/5GF7Lt3oUfSJ4DcchMpst4ZJ6QkD9JKOz5MsRTmdEVusgoSMGCbv6WU
	 P6weiOLi3FVFCcZOCWIuMFXOct1JQ5eQ6guY8ZE3+xOulG7ce4ICHWsNtH8dALRcuOkuQ
	 HjXgNzQprBNt/MSM0I2InPU1CFRM4XCOlEI8gMQ61ba8z3jlt+1M5V51DfJhI9jXjkpKx
	 9HteoVV72RQop0KRiCkMStWGkF+923/pvUQFCRYL0lJBbx2Bpm/5Zfr+T1bqSGgV8TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Uj4REG/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.14
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010014.outbound.protection.outlook.com [52.101.85.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975CF606A32D;
	Wed,  9 Dec 2026 15:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uj4REG/e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dabWs5/eXGMOiz+D2Z5K3S/LiWmo0hvR/DYxOVfF993k3R4l3AnNNDUHD3rY+I6aoYU81GruusSP28GlapSbfsd2OLk1aauEeG7AmIwc+3A40gly2IccQ2YJajP0n93ijZQj8TmHdefjbQ6cxD1Sry6niAyv4wLFN0x0ouuzRoWPKOmSA0GVYAPZSMQm+SghMqiedCQ+A9P7lhXzQzzt86sLZcHHLEGdFJYJZOOpPc+r+KOQXeZ8KNjQiq3EiuQ8sIVg0Adv+swquou47PFp0IMEEsio7j4Rufb2Cv+gpXtqLCIjfEjotcZthAvlKuYd6XPtM/qmcQIENQ6JUwyfhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=szoeZHER+JPqlZzGU+dAcdAQeFDkGR1l8go84wG55XY=;
 b=sr2zDBXXw4C+TqhKbkrdt4yZ3jfUfvkU4QB174WBnvNxPBVrLob/zxzGgA5V7uCY4F6LuTZptDDggmensSQGKCDGHnkCrERISbfihqa5TCAOAxfOmmgfK7Lh3EDGBsvfqdI/wTcC9CBIFMOIj1G66MiZosWJ1wgl63nfyoHtxqYgT5p1BYRn+Ugnvw8vSv5sAmhKQUS54GzATxIzBAy2cNMXSBZfO3B0NsEgwUGV9RdzqfQkhNclfJQT9BYHvPzlXeuIucwCqO5IbuEgFJB9W9TFTrqH2B+Q97JMjgBdAj/YeZciQLTGj1ar7DtlnWJOI64q4nrjV9aT5ee0gcdknQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=szoeZHER+JPqlZzGU+dAcdAQeFDkGR1l8go84wG55XY=;
 b=Uj4REG/eAWK6gdygpAzsEOxn4h/eOU/i2uXAZB/pqDQkgDp5kTqxpbaiT0fy1PkeyauNDWz9m8FdUhKLIK+IC4oJeA0De+zDPIYTQKxTzOPDhF9IAm/lVFup7lqtS3oXrFLhkkJ+2AW/DYJJ+h269xgJm4GJUygMJMQI9lVHUCs=
Received: from CH0PR03CA0214.namprd03.prod.outlook.com (2603:10b6:610:e7::9)
 by MN2PR12MB4176.namprd12.prod.outlook.com (2603:10b6:208:1d5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:37:07 +0000
Received: from CH3PEPF0002457D.namprd04.prod.outlook.com
 (2603:10b6:610:e7:cafe::5e) by CH0PR03CA0214.outlook.office365.com
 (2603:10b6:610:e7::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:37:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF0002457D.mail.protection.outlook.com (10.167.252.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:37:07 +0000
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 09:37:07 -0600
Date: Wed, 9 Dec 2026 09:36:50 -0600
From: Michael Roth <michael.roth@amd.com>
To: Sean Christopherson <seanjc@google.com>
CC: Yosry Ahmed <yosry@kernel.org>, Jim Mattson <jmattson@google.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
	<thomas.lendacky@amd.com>, <kraxel@redhat.com>, <joerg.roedel@amd.com>
Subject: Re: [PATCH v3 1/2] KVM: x86: Check EFER validity on KVM_SET_SREGS*
Message-ID: <nrqykydjhfoc5fzjys7to2nwmzlcqysqhapfajay7aep2xvyjq@xtftomm2jaek>
References: <20260713180153.2728382-1-yosry@kernel.org>
 <20260713180153.2728382-2-yosry@kernel.org>
 <CALMp9eRhWq+MXj8zax8hS48eZVE031kctfa=SC1ngT31iBtC5w@mail.gmail.com>
 <CAO9r8zPe0ONLFaL+ZLM4qs=8EeUzd+Gn+vzsOxryga3SsK4e7w@mail.gmail.com>
 <CAO9r8zOrCMqBSnxqxnqj1M1Mmr5wMU0H9uVeNuOYKLwhvQA0Sg@mail.gmail.com>
 <ampnK2k6oL79wCzV@google.com>
 <pg5doltrdhj45rsp2m4s6dnxjar4cz4i2yw2zsx5zxlkbhbrbo@pcxyzlxpjmru>
 <axlrOlWc8FdNKXr6@seanjc-mac.roam.internal>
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
In-Reply-To: <axlrOlWc8FdNKXr6@seanjc-mac.roam.internal>
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457D:EE_|MN2PR12MB4176:EE_
X-MS-Office365-Filtering-Correlation-Id: 8558bd51-dd61-4017-5bcc-08df560a4873
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|11063799006|4143699003|18002099003|22082099003|13003099007|261022105027099003|10067099003|261022075727099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	yYdlQazQOC8h8zIc6Za8eMHaPD0TpDfzP2IMky8Zx1ApeEfb1RnksO+pVybCdJz5mm9AMM5AYQJGfEdrpxNxauoo8o527rO8aQWUy72PoUrFOOSBaj2jeT4JSx3mb8kp09GxWkMUI4RKDVXx9jm+qMXovU4KAqsHtoxuPId6NpVGuOrb/hSGEElnAbrJhslpL07sN/HSOJhMsgnIJ/setpveLew2QGh8yVLMzDD615X4SnEli6MlFDfxpeStOLFNMEXbcBO6olLW4RLDUWK1ercM9rYp0q/Ql62/mvibr1Vul3zYQnXSb3H0j8+JpeP89KSih4UeaCC6jukPvbsBKpjlB8wvIlBFEBRnrU5SEHxQB+juAZ8WHpflAgcucbYs7dpsyp/I/oLXv3ue66rWjnfI/TZIEn+Pc3vHHjmxwJ2X8P49EOgDbam2txuOioSXH4TalUlouYjCXzKxqUakHWntbCByv6teSS/orjAPDo49uioPGmALyPBF2dSgPdBtwzhu4cZNxtRv/t6HDgH7C/5q+XBLur/WIabdB+mR9Sv5/DDRkwO6ZcxqG1jEQkrIKZfHJJLUfBpDvzOjqMrMKKUA+wJKoe0+qtDIsgqWuk/vmH2jREy4c24lXOPdFMmefBQ+e0JHH+z9Sup5eU72rQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(13003099007)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PpZBst/DvNe89QrI+U2PZlfkguzM/A2JpKPYTRYk2FUv67Om0yQj7KwN7U3BjWUt7Kg5qazbhuoBQrvolFxDJSTNI1mwymI90nxJRSldVC7vtxZ+rzEhyT3SCBsFQIArPNOsME0T7Ox8EDUWrTYMiHWccgG2IpK5GmTZKJZN0uyvtzXgM5a1cHW6v6TIaJr5ryWguOaWAzljy7HJ7yJoS7nQ9mfoOnCsNDxzX32RdbWsRJrUVMhnngPMEtdzDKiMyNPO8+IOxUkkCAYiWLaP267MCm0Su3uE2YU2XhMDUkHIA5fV3JB8Nwk8qWPhP/vkc3FRcIPxq3QnFAS2zoZI2h+91vegFkn5s0Su4xf43CB+ZjaPB8YZKc6EJ8EU7ORZ9en2TbiMN+C5pqfr9/VYSptAUKmcxDfQ8qc6I2Uj3iAS/3PosBERrcvyIUD626lt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:37:07.4497
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8558bd51-dd61-4017-5bcc-08df560a4873
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4176

On Wed, Dec 09, 2026 at 06:52:42AM -0800, Sean Christopherson wrote:
> On Tue, Dec 08, 2026, Michael Roth wrote:
> > On Wed, Jul 29, 2026 at 01:48:43PM -0700, Sean Christopherson wrote:
> > > On Wed, Jul 29, 2026, Yosry Ahmed wrote:
> > > > On Wed, Jul 29, 2026 at 9:52 AM Yosry Ahmed <yosry@kernel.org> wrote:
> > > > >
> > > > > On Tue, Jul 28, 2026 at 9:53 PM Jim Mattson <jmattson@google.com> wrote:
> > > > > >
> > > > > > On Mon, Jul 13, 2026 at 11:04 AM Yosry Ahmed <yosry@kernel.org> wrote:
> > > > > > >
> > > > > > > When handling userspace SREGS writes, check the validity of EFER (i.e.
> > > > > > > allowed bits) before writing the new value of EFER through the
> > > > > > > per-vendor set_efer callbacks. This prevents userspace from writing
> > > > > > > bogus values (e.g. EFER.SVME=1 with nested=0).
> > > > > > >
> > > > > > > Note: on KVM_SET_MSRS, KVM only checks EFER validity in terms of KVM
> > > > > > > caps, not guest caps, so it is possible to set EFER bits that are
> > > > > > > supported by KVM but not by the guest CPUID. Potentially allowing
> > > > > > > userspace to set msrs before CPUID.
> > > > > > >
> > > > > > > However, for KVM_SET_SREGS*, check the validity of the set bits against
> > > > > > > both KVM and guest caps. This is consistent with other validity checks
> > > > > > > (e.g. for CR4) that check validity against guest caps, which already
> > > > > > > imposes the need to set CPUID before SREGS.
> > > > > >
> > > > > > Where is the requirement to set CPUID before SREGS documented, aside
> > > > > > from this commit message?
> > > 
> > > It's not, because it's not a true requirement.  And for me, this isn't about
> > > whether or not KVM has a documented rule, it's about how likely it is that this
> > > change will break userspace.  And for that, Yosry's statement is perfect: the
> > > risk of breaking userspace is tiny, because unless userspace is getting creative,
> > > it already needs to set CPUID before loading SREGS.
> > 
> > Unfortunately, this sort of breaks userspace when using IGVM files for SNP
> > guests, because IGVM by design is intended to produce the same measurements
> > as what KVM/firmware will produce, and since all SVM guests require SVME,
> 
> No they don't.  Hardware requires SVME to be set in *hardware*, and KVM takes
> care of that.  If IGVM is trying to mimic that, then IGVM is broken.
> 
> [We discussed this in PUCK, and generally agreed that the IGVM spec is flawed,
>  but that's largely a moot point since we need to avoid breaking userspace.]

Ultimately what matters is the measurement of the resulting VMSA by
firmware, which is the state that IGVM is attempting to provide control over for
calculating predicted measurements and guest behavior. But I agree that if
KVM is always setting it (out of necessity), then it is an illusion to provide
this "control" to userspace rather than having the IGVM spec spell out that it
will always be set no matter what.

But as for existing userspace implementations...

> 
> > it encodes that into the IGVM file, which will generally result in those
> > bits getting passed on to KVM via KVM_SET_SREGS. For SNP, we don't
> > support nested virt, so the CPUID is purposely not set, and that results
> > QEMU failing on kernels that contain this patch.
> >
> > So on the userspace side our options are to:
> > 
> > a) Keep the bits unset in the IGVM files, and update expected measurements to
> >    assume it will be set by the hypervisor instead. This will require
> >    updates to a number of projects.
> > b) Keep the IGVM as-is so the expected measurements can be produced the
> >    same way they are today, but update VMMs to ignore/mask the EFER.SVME
> >    value and let KVM handle it internally
> > 
> > I'm not sure we can avoid the userspace changes since this is out in the
> > wild,
> 
> I thought IGVM wasn't yet fully supported by KVM?  If userspace needs to be
> updated to get a stable, predicatable measurement anyways, why can't it handle
> EFER.SVME as well?
> 
> https://lore.kernel.org/all/20261208140420.2517613-1-joro@8bytes.org

This would allow direct control over the VMSA, rather than going through
KVM_SET_SREGS and having KVM build the expected VMSA on the other end,
but the latter is how IGVM is implemented today.

So it's "stable" for a particular implementation of KVM_SET_SREGS2 at
least, assuming any KVM-specific changes to the expected state are accounted
for when generating expected measurements.

Joerg's patches potentially avoid this dependency on KVM_SET_SREGS2
internals by letting the VMSA be set directly, but the main change related
to "measurement stability" is that KVM will sync the same reset-time vCPU
state to each corresponding VMSA page and measure them, which means
measurement will change if you simply change the number of vCPUs, even though
all the AP VMSAs would have identical state and SNP guests can
initialize their own VMSAs as part of AP_CREATION and so don't really
need to measure AP VMSA at all.

So I would not say that userspace *needs* to be update to make use of
those patches, whereas it absolutely does need changes due to this
patch.

> 
> > but since it is tagged for stable would it be worth introducing a
> > follow-up patch on the kernel side to whitelist the SNP case, since it
> > isn't really an invalid usage of EFER.SVME=1?
> 
> It's 100% an invalid usage of EFER.SVME=1, it just happens to be sanctioned by
> the architecture itself.  There's a joke in here about this having a lot of
> similarities to the current state of the US government.

That's fair :)

> 
> Anyways, if we need to fudge around this in KVM, then I very strongly prefer to
> strip EFER.SVME on the way in, because I don't want EFER.SVME to be set in
> vcpu->arch.efer as that gates all of the nested code.  I.e. allowing EFER.SVME
> to be set willy nilly is a security issue waiting to happen.
> 
> E.g. if this only needs to be done for SNP:
> 
> diff --git arch/x86/kvm/regs.c arch/x86/kvm/regs.c
> index 3621f1a47d37..89082350602a 100644
> --- arch/x86/kvm/regs.c
> +++ arch/x86/kvm/regs.c
> @@ -580,6 +580,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
>         int idx;
>         struct desc_ptr dt;
> 
> +       if (vcpu->kvm->arch.vm_type == KVM_X86_SNP_VM)
> +               sregs->efer &= ~EFER_SVME;
> +
>         if (!kvm_is_valid_sregs(vcpu, sregs))
>                 return -EINVAL;
> 
> or if we want to smother everything for stable@
> 
> 
> diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
> index 3621f1a47d37..08bce30371e6 100644
> --- a/arch/x86/kvm/regs.c
> +++ b/arch/x86/kvm/regs.c
> @@ -580,6 +580,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
>  	int idx;
>  	struct desc_ptr dt;
> 
> +	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_SVM))
> +		sregs->efer &= ~EFER_SVME;
> +
>  	if (!kvm_is_valid_sregs(vcpu, sregs))
>  		return -EINVAL;
> 
> We could quirk either one of those as well if we want to make it abundantly
> clear this is a hack.

I think it would need to be something like the latter since it also
affects SEV-ES (which I unfortunately hadn't yet realized when I sent my
initial reply).

Thanks,

Mike

> 
> > That would reduce the chances of other VMMs/projects running into similar
> > issues.
