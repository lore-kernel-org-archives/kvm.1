Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828996;
	b=De8TisFqhNpz17q9XypVAYI26dV87HvtZE77g+Z28/Tl5t9oHTLzClYbQrck8tse/VJk
	 WIBnF7IaOyQMYKiX87WrRvLkUpVw2RwiZEwYwVLO0Ihf0yTL4giPQc4wY2RK10aVZ+VUY
	 Ki2JJe6sCkCTRpqA/f6R5mVqGGtunL4g4oINIS5PYrqkId00nXtc2SyTPxnSL5b1Rtxul
	 ji/yWvU2tSjjTdCs2hTR+50M7GgUp4SFTJhqjl/aKX7CTNweunzc9eSydCl34RbpO7GVH
	 F5caBkpjXPYYGWBtdN1HN1rzDmii1m/deNDImw+SRQSGpyO7ovEPV4IdCmVR1WdtCLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=XA2Hf+ZqaG7127CUmFpRaHlhRUNQqdx8j4Pge35drzU=;
	b=QZlfJLiKj8mwljpET8FS40/ENdI40pvARUcXieqeswYdQcfIy30O+y6/Dz+s+qynoWSa
	 yQUikERaCHdh5echCEzyTizupgAUv3YRPFf0xbQZLl8QsC2CCb+05V+bYSaCSrDtUPg+3
	 Q/LgHR3DV7uKhQDVbbd6McP1RBF3fGejzJ6SMO4jHQjHvya8xg7LKYjRjcUybdMH1v5nL
	 mwnY42auBsNMh3dsicEq9OMoo8UTRUfIi2uRQDLBOUDG0P70YvDIF7PH1UpuOWsGNS5Jv
	 iglykgpgzUwC7uCaUhTi+rtXB8Yj9P2K2xd/QMuRaFE1XGuclWwrBLPgj01O7gruD3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djWl6W6m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1879C606A32D;
	Wed,  9 Dec 2026 15:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1879C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djWl6W6m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796828997; x=1828364997;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=XA2Hf+ZqaG7127CUmFpRaHlhRUNQqdx8j4Pge35drzU=;
  b=djWl6W6mHVxdV+6euBtG4S6OitbGbUdLJaWStCiz378GefAylu3tO6/Y
   SHBt0R7VnYHUEdDQyprQbRN8y+efiz8hVykOiSJPu7bKLsqLRw832RAEC
   3x2xnQgl8rQxlxBJC9Fr9NeP+KO4pUaUVwC8qfkiCP1u9jBn7dYu70b/s
   KTI2uyrVNLpyXT5QK/uBqApK2B/9paGzvn6ysBGsbIGW5W+SRAbF89/ib
   2kH0FSfVySm1802uFFIxwi1M+PH98EiIWJlyVFCTbr+/Zargs3RQAcBhv
   bgaVSKqTkZtG8lIo8K24dLlVpgUFf8KprnBGgMHLqO0+3pxgBXHAFdMu+
   w==;
X-CSE-ConnectionGUID: WSy/ApvCRSq4xbU/17Ruow==
X-CSE-MsgGUID: zfeJOYjiStSGr7Nz6+59KQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5841768"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5841768"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:09:56 -0800
X-CSE-ConnectionGUID: TnIApmxGTMOHdNmqv6pSzQ==
X-CSE-MsgGUID: OgPsa6ukTSCmsZ6Qi0N+cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17030158"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:09:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:09:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 07:09:55 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.36) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:09:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MO6xy18j09LxAr2RdcxMDgMJzhI9Gou1WMIY5ngR1VBemBNLTYOdh4nGX73kqPbBI/0vk4PcJVZD9HeHNXgHl9ParKCjcVlGjoVZFYSs1apin4XA+rFhwLeHXLEhHiCbpwGG50ASfmXKmj7GDbhqQi3dP6bCMMYXD8Wc2GhbBPj2xuSy5CSXy8Jj9YafLivRnDeuZIWWq32jaUnWkfdtJbzqxeA34bVTmaqwg5Yp4PhPl8HclvEwt4egAzNc27Cn2yB7J5n53yR0xwp5dDzh44YwRtYEAe+d1vKM/0FDgHyjMbI9rC0Dz1003Tk+Xf+aNL642zBKoecCje5thVC5ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XA2Hf+ZqaG7127CUmFpRaHlhRUNQqdx8j4Pge35drzU=;
 b=y+aZ3dVUVhuuM/Jg61M6xH9ACx7EsHvZJ3Y+Q+FVls80FfBDlaqMPX/gfLLGOScsLDBjwrAWWjjQQ2Xs1vDAeNuAsgvNsE86NbVsBiVlFH/TWF1yBtmpl1L7MEHrQ1EW3K5lhvfjX2M1XTa4UjQNVDdPCObKGE6sbuoQ6lZzRbde572o9FGuDxIDupvy28k/50aMi0q9u7DPGeJz5KFwtVQbRDVQSCNguELVwf77PfA0I/B7k8M7SD3VHu0milHYKwYz+zQShOoTkV+G6VsW8F9nKDb5XQ+SzoTM8E9LN6pnwdepFt7Yg43TdAgXj6iM7/YbkHfojv4L3hghY+jf/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by SA1PR11MB8326.namprd11.prod.outlook.com
 (2603:10b6:806:379::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:09:42 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:09:42 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "pbonzini@redhat.com" <pbonzini@redhat.com>, "kas@kernel.org"
	<kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>, "Fang, Peter"
	<peter.fang@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Thread-Topic: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Thread-Index: AQHdhBxVeJDfFWxPekmaSONILfvMSbdU1mcA
Date: Wed, 9 Dec 2026 15:09:42 +0000
Message-ID: <ce0b31532b3f3ba2db1de30608127146b442feb0.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204182022.324230-5-peter.fang@intel.com>
In-Reply-To: <20261204182022.324230-5-peter.fang@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|SA1PR11MB8326:EE_
x-ms-office365-filtering-correlation-id: 618c29a9-1c63-4aeb-4bbc-08df560673df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|38070700021;
x-microsoft-antispam-message-info: vfd7g+Y4YoiAwpJRGgd0FZ1A8Np+q8ErvqB3k1PDTEdAfXfopQhtrhC3KAQc9Agm6lLyzMnUq3RnewodRKaKoXMrf3s45Ubb+s11eHbARqK6UrLtvflx9dx/z8znLZzbcaqEWmau1+fvdpuj7PJgQSzWksHo6zO7IzWCj3yqdIgHnLzGNe2ukc6tK/msTtiC050tbRRWvnLJSM2xIZn+AzGJZLowW3k4WVJ1hnbCX2/bnJJhZOU8MyzKVXo7P0Bc2KOovNi0LfdSmDAZFJqeLt/CrAzKtfpt1F0qm0vCb7NKW5y+torj1bdN0PzRytDbV7bi2jiDQUpKx4A6Yhce5l/6cz2GscQpLuCOXy9kAiGXJPWxuTDYKajvgnCJo9BMbEIIP43Mbw70xvRrvaGlV1iyi7r0H8Zv4X4v6SdUOwxbQOigKlQfTkVEUuzvLg9yWjGYHieYebacE2QUMc9Oq4qrntVu6Q55IF4zuQteuP4+bmzWpNZMfqkG41O597XeTGQ1TT8nXB8wGqb3eHM26ps0+f3oSmiWSwmPW212jtdybvJeaNXrHLMScrVa7xITSy56hInh0y1VLPaMs6v7DnHnyql3DJ75rKoIQgaAaFwQ+jOt/Blu2c5AR8wsiJ0CVwIHvy6jddFSXLpxo1/BwoUKisf76Ma1XOzRIN+cR4QiB+X0khefzj1kpGkAgGySn/og1m+7OxxaTa5XlTdhxxMPjehd+f9C32g5WgI+Gj8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TTVDaDdlK0VnaVg5SitsMmdlSUtqdkxHRFp2NkdzclBBSlptTE14anB0SDhC?=
 =?utf-8?B?dXZrTjh4aWl3N1Z1UVJMSEQrQ0V2UTJISDVhZWhVWVlxVmNCYkx2RzdpOTFY?=
 =?utf-8?B?WlpWSDlpR25RVllTUUtjb0ZRWnc0Vm5xT28wTnAvQjloanAxYUpmSHN3eTR1?=
 =?utf-8?B?YllpTjN1emxEblFicUJwbWt0aURoSng2WlhETjRZdEgrVGJaTjNBb2taV0Ux?=
 =?utf-8?B?dFJzQk9rd0cwVkF5UVBnWGVlRUxKakZJREhWVXQ3VUJKclF4K25mNVA2VER1?=
 =?utf-8?B?dkx6RDc5OXVRRWpGeUxJTVNrdjZTdFVlanQ4T1NmM0hiNFhMTEoxYzk4bXlm?=
 =?utf-8?B?NlN6U29LMVVCQTJjbXFWdWxIdW16MEZXYUhjekRjM3Jya3g3Tk1Cd3FpeGRa?=
 =?utf-8?B?SWJuczlwOVZ3WjJDWHRoT25RRHBIQS9ibDM1cDE3ZGdPcktudTJVRk1mTklk?=
 =?utf-8?B?L29CYW9BMm10OEVoclpMRHpMQ2Irbkk2UnR3Z3BWb1BqUFpWZG5BOVhXU2JD?=
 =?utf-8?B?ZC9CN0ZrWVc1NnQrMjZrZTF6MWtRb1p1eUZFaU0zZ0pqK1cySERBZHVIUU9Z?=
 =?utf-8?B?QnVYYlMzckxha1hXb2JOWlE5b1dmdmY4Wi9Ra3cxZndjWWZrTTR1QUVmNmZC?=
 =?utf-8?B?aUtocFFvS2VxVnBSaC9HZUp1cktwWTBDdWsxWXFGeGVVZW03QyszdlhpSEFT?=
 =?utf-8?B?akVIaWkwTlh6MFVpdHg2MCtET1Q0aEpKWit5MVprcThVQ053UUFSNVJWb0ll?=
 =?utf-8?B?RGpNc2dudWlZUUExRThpdzlBTVRtWjJldnU0OUFucElGaU0vMGo4bi9kVjJK?=
 =?utf-8?B?cS90S2ZlMzlqZ0dQMTZMYzF5SUJDelAvRTJrTm5QZjR5VDh3SEo3c3U5T1B1?=
 =?utf-8?B?VFd2MU9pbGJmOGlITi9NanVoK1NtT01vREdBdFlaOHBQUEViNVp1b2k4bysz?=
 =?utf-8?B?T0JaTTVKRitTQTE1TWRDYURoNy9VblZYcVJIcHo4U256UG9SMFRvc2FtZGVy?=
 =?utf-8?B?WnkrN1QybWh4NE1GUEllcGFOYlNUc3VxWWhnaGNpeXlLS0Z3Y1VWZ3Nsek1y?=
 =?utf-8?B?dVF4enE5WElMZlIxT1hoUExPOGNJL2YxVmRSMWhqWGQ3VFhLN3EwTGoxaEJh?=
 =?utf-8?B?YituRHF3L0s1SE93NFJwNENSL3EyZDJKZjB3b2oyUmpVSGJWR1MyNkRsRFBN?=
 =?utf-8?B?WHFESEZ0U1BDVzZXWnQwbzhWZmdkOHVHYXFMNkI5eGJFTks5RURUaVphU1cz?=
 =?utf-8?B?SWtVVUNJNGpjV2hjZERzQnR3MUNUM09MMzJhR0x2QisxNUlkRXpuZ2ZPei9G?=
 =?utf-8?B?b3VWOURmVnRBanhMYU5seCtPeENBU0Zoclg5TEh3NzFOcVMyNVNtbjRwM2lE?=
 =?utf-8?B?eURXTHdoTEo4UDNGeWx1d2dSVzliZCszNzQyRjl3RFdLSzJaQzNYdmswcWgw?=
 =?utf-8?B?ODVjdnRRT1ZEYWNTeFQ1QWtUSjhRU2NZaGlnYWpTb1VwaXVDR2VTKzM3VnJi?=
 =?utf-8?B?T0NhclJhK3d6Um8zRGdXNDlxUGFROHFxS1ZUU2xMWFRrejM5dklOK2tHeVd3?=
 =?utf-8?B?cCtFUTQ4dmxJODdtdXNyLzNjUW0xQ1d0WkpvOVZXL3NYdkxpOFBlUW1XU0FL?=
 =?utf-8?B?bndGMmFCNThWeXRuYUVOcUo5U241OFYzYU9GVkJvd2ZMNDZsOFBLY3gzeWI5?=
 =?utf-8?B?TWQ2U0pQamFDa0lpRC9tRmtuS0VENG5Nb3BqUm9ONDRvcGNnaTVUeDRlV2dW?=
 =?utf-8?B?eklhQW5OcG5MZ3Z2K25CUVJrWi9KMFM1TlUrSU5DV1NQVmtNMldNbVhjQTAw?=
 =?utf-8?B?Zjlid3IrMytUZnJZOUdUVHlOeExNV0NKMkxjVlU4NWpkTGpweGg5UWJPSXdO?=
 =?utf-8?B?SFpMcDJYRnBqYlhPcTMvSnh5MzRPS0w1UXBnTzRYcFJRd1o5M2t4WTZ0Mi9n?=
 =?utf-8?B?emJqMENCbGVXdlF3Q3Q4N1VRQUM2YjJSVFBHZnpubUZmbTVKNDBHYzJUR2ZY?=
 =?utf-8?B?cExyZnc0c05zYzNWTFVYQ283ZEdTVm54M1JCeXhZVFJLZXNuTGs3OFlPS0FQ?=
 =?utf-8?B?Rm5LMzBybXNYdjBWMkZwVWlvbGtUeFd6V2VLK2NHQW1uNE5hMS9OWUVYZG9p?=
 =?utf-8?B?UStNM3kvTWx3NWZSZWxEMmxCOFFzbHRiVlp0M2F0UTg4Sm5YUEFPaUdlRm9V?=
 =?utf-8?B?a2ZYQU9RZDRLTHViRDBkMUgwTGk2b09ZaUE5ODBDeDRDcWpyUzMvREM1UnVV?=
 =?utf-8?B?aTJtMm1TRjZiaXRwbngxU05qTndUV2E5ME4xU0NDSHoyaklsazY5NFRkS05h?=
 =?utf-8?B?TVcvdVlsbXN0WWFkRnBRQjA1MnZyVnptR0lZdmg3OC9QL1g5Y3lhTXMxT09o?=
 =?utf-8?Q?6r0bYh+54rA1FZ/Y=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A5AB3844409DF647A8D9291DD436DA90@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: m1XQWl2KJeHlmWePUF3wcemJDZtiGfdhYCq6iR62vp5LlM6TUD78FCTI/GbLgifEbvCpuJPeByKVhaJh8AI6UpKzRAnAqWsLWblvdkhhRG/TyA8e2/7nVeTrdstAlL7H5LZD93VA5DBP4AuUaQa+DsBtdMfYB8Y9wnxZMbp3hIDUK76lODLjgNK5o05dC0DSXAilXQ04RlPyekGxSTVQckCOO4I69qJaDrHH/aZISaym7I0Fquahrqfi7P9MYZ7UDQggxTEzrKWt22TcIeoYDqxMwpS+lMxde+3A0Pq6QeKXeQ7shjKITeq8ne9tcI4gxoUGNUTfHEVLj/NM6gQ5ug==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 618c29a9-1c63-4aeb-4bbc-08df560673df
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 15:09:42.3549
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KTsYlBTQ5vHRA1Et+9EJJDjzo3F2CX0UBWBz44ebSpjXPLMRd92QCTwxpU4621b81OYtQAtgZhOfdqZB+INsCukJ1NUd7IxXbfiB3UhPUw4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8326
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDEwOjE4IC0wODAwLCBQZXRlciBGYW5nIHdyb3RlOg0KPiAr
CXNlc3Npb25faWQgPSBpZGFfYWxsb2NfcmFuZ2UoJnRkeF9xdW90aW5nX2lkYSwgMCwNCj4gKwkJ
CQnCoMKgwqDCoCBudW1fcHJlc2VudF9jcHVzKCkgLSAxLCBHRlBfS0VSTkVMKTsNCj4gKwlpZiAo
c2Vzc2lvbl9pZCA9PSAtRU5PU1BDKQ0KPiArCQlzZXNzaW9uX2lkID0gLUVCVVNZOw0KDQpUaGlz
IGlzIGEgYml0IHdlaXJkLg0KDQo+ICsJaWYgKHNlc3Npb25faWQgPCAwKSB7DQo+ICsJCXJldCA9
IHNlc3Npb25faWQ7DQo+ICsJCWdvdG8gb3V0X3VucGluX3F1b3RlOw0KPiArCX0NCj4gKw0KPiAr
CXJldCA9IHRkeF9xdW90ZV9nZW5lcmF0ZSgma3ZtX3RkeC0+dGQsIHNlc3Npb25faWQsDQo+IHZp
cnRfdG9fcGFnZShyZXBvcnQpLA0KPiArCQkJCSBncS5yZXBvcnRfc2l6ZSwgcXVvdGVfcGFnZXMs
DQo+IGdxLnF1b3RlX2J1Zl9zaXplLA0KPiArCQkJCSAmcXVvdGVfc2l6ZSwgJmNtZC0+aHdfZXJy
b3IpOw0KDQo=
