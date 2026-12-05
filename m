Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796435407;
	b=dkSTMIhQ0UM2BjUsQYcTXrObrfv7GpNyP6WmuaXRGPcTBWlhSP/8c2v3XvCvwda1Li4Y
	 KF4RIsA1ruNjHkldnjIaD7fVhjTpHEuZ8zwmoxc8MbjkS6Y/MAOz0ujsIr5CihWB0Osom
	 AR0Hqk6ASbShDCqNMKDngo2PMnRiiHdeorkWKDdH1AVj6h0YZejbkm+d4E3WTY+rgn2+9
	 aY1w6WWpxin/xf6WeoQzqAVYn0EGkPnLvVP2rCY8G/IBMHT0c3RkMTszpeE/x8+cXIOdu
	 afYEQrg31/IsKc0C+uRFD9TD4wwQQH97Xzw+SuWHdxOs7CR7NgsufqpHk4qmIbdB0OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435407;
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
	bh=rWAuv9tgWiZXk4uXL26OUAGvp6j63aKtwhbcrSUWSCA=;
	b=nA6iSlaoPXZ/KE7sf69P1W2D5N1bLlp6SLWNw44mLs8IHrCZjuATYNF7JAlnMQTjgxHA
	 fF2tZHY3A5ItU7ateiAWbLRFttnEgL0unBbiJdQOvQORpI/1nlpG19AZtF96hWyCP2MuR
	 Qho46b4m/YCxgT1eWY34qpso3rlegs2DcGXU4XSvu+S9dUxVe9r1qmlQTlYwNsEUFI2c1
	 U8ai1vIoHkGdbg0iwz5Khe/FTucM/yS6CbFtDPNuatYXJ1fC0GAHDqoYHBXQ3vecDiXgt
	 mFkiKalDKq6JeWl7gJdBdzeRGgOR4nk+2wBQtD7Pf/HgFSryrGZumyzXhamGRzeMk5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmngtXKl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95275606A322;
	Sat,  5 Dec 2026 01:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95275606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmngtXKl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796435405; x=1827971405;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=rWAuv9tgWiZXk4uXL26OUAGvp6j63aKtwhbcrSUWSCA=;
  b=QmngtXKlhG5Q7XIBpSfW0G8f/h7e38XtjkkAZ0WAeCNW+LmPMR0K3Xmy
   pEK+xvJ/IrhL771IiuQevcdsqZf/8D45PgzfkLaUZLIFZ332PQRSB5u04
   0BVIML+knWysvcid+G9c3P14Q7jFcUGkx5BkVikJUq/uH3/CW4XguQ+r/
   dcQP91wumh75UP6M9CUITY92nnexkLutqpYg0Y7P9Ri8eTRQUBc37n8Zq
   RM+KDEjkZ9+ZikE1jzj79GXz2lP4wfYxLPdaXAmrbX1WDXyU1+7Zs66rL
   ycrlfwMhBPY6cjpML7thKOGrs11VWUmGiVK4KQT1xjDHRz06KNRCG1yf1
   g==;
X-CSE-ConnectionGUID: tOvaeJmgRKemROAbGwo23A==
X-CSE-MsgGUID: yeDw+5fnRKmiRbxtBngagA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5470498"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5470498"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:50:05 -0800
X-CSE-ConnectionGUID: zNgHLDCYQDu3ae1kpfnu5g==
X-CSE-MsgGUID: rQx3II8KTaeZIzrBHr6UNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14020822"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:50:05 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:50:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 17:50:04 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.49)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:50:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOpCFObTKFgIfvnyQsKRIqY6i7ty0QDP9Q5bxN/OBdc7oXE1hCDs8hjOnGNb6Q7w/uXvtO/0OxrDd0XUjBAcGOMK8HxT97LiiK9hZAa5I0fJJkvt96NmPD8X3VHLvPWAcnZikoDwDoapDDVkALfmiIUS/6KVfYSIMfDRriomakE/X4b8ACeYjwMSwdEXgvJhYmCg0n3E3VxrFS4cAnoADqrYIcKi7wkW77qLkrnH1Dcl3fQ1q8foCQ7n8dJ51uY4YQvglmavhz/rbtAusolyI2yqWHEgxbaA6NA4rH3/7Nm/53w8EBpgd4DDcsbDpsiB7ZH5dI5GjPrMv6OXP3UDrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rWAuv9tgWiZXk4uXL26OUAGvp6j63aKtwhbcrSUWSCA=;
 b=AS6b/L3JMZU4xqto5HDCWfkxsGBV9QEuH8fu4qB85wI9McUICTdx4gNxnLTxqn7bX5D+k0kJb4c4MtbB18r7IwU7c9rzqENEMZTM9oAxAubnGvMgtMvcc+OnlL6wpJcLwk3/d5rCRMLMMkvSECvSWnPTBA5neTuVkjjiiiRaP4Dnx8dAXdJ5pY3VTGfbSdlZxS17VCbGtn7ainAiGRqsQsZBuG/lEZcxbrE+j+nm1iVPsAYEi8kz4iZUMmb/YSR0MnpexNxx8IgzTyY9v4BGMPq4Hv2E0agpHb5XaqTjq3CvVnsGPrD2idQEM/lKvDubRr6gUHs3Db7ai3Fek1qNzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS6PR11MB894442.namprd11.prod.outlook.com
 (2603:10b6:8:529::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:50:01 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:50:01 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "jgg@nvidia.com" <jgg@nvidia.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "Hunter, Adrian"
	<adrian.hunter@intel.com>, "Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "nik.borisov@suse.com" <nik.borisov@suse.com>,
	"mingo@redhat.com" <mingo@redhat.com>, "hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>, "Fang, Peter" <peter.fang@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "Mehta, Sohil" <sohil.mehta@intel.com>,
	"bp@alien8.de" <bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 0/8] Enable DICE-based TDX quoting
Thread-Topic: [PATCH v3 0/8] Enable DICE-based TDX quoting
Thread-Index: AQHdhBxTbe6zjornyEKe5OBDckaQ4bdNNYuAgAACKACAAACiAIAABgUAgABOE4CAACE6AA==
Date: Sat, 5 Dec 2026 01:50:01 +0000
Message-ID: <23b7789d1e599d70f7551e5d3e486912572fbb50.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204184007.GF1691862@nvidia.com>
	 <e289c7d89ddd45a267e83bf2212c22aadf98a9d7.camel@intel.com>
	 <20261204185006.GH1691862@nvidia.com>
	 <ea6e38329928876e0c2d7a78991a8d4f69431ad8.camel@intel.com>
	 <20261204235105.GI1691862@nvidia.com>
In-Reply-To: <20261204235105.GI1691862@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS6PR11MB894442:EE_
x-ms-office365-filtering-correlation-id: f3268a38-588a-4e47-4799-08df5272133a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|4143699003|11063799006|5023799004|6133799003|261009223027099003|18002099003|22082099003|56012099006|261026140227099003|261022075727099003|10067099003|261102124527099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: tn+7x/ncjeN2T+OEU3iWEecocGQ88SYCVTmGi6AT6OY+WuS/AgJNoldzAnTQSOI2sKLUq76aqg6G/VblqKZc8YQJXkhhmYviJNI9gtjsX0zrGhhNOuCrrq8Ss7H8zSfQnpDORx1kakmm+slhR5jpFS0iC+aXsS+8PGT6aapMzkIjh0EfFZ/EGwM2ZWcSzSVXf2KEtH+Cf9sBivfXvwEAyWsiVv/PgCGgnVH5U9tHMGCqkrkSidg1r3alVIqp7Hs4HlK5m0Oogm5kRT2B9H9km5WnAQNr8WSWuzTSoqvlwCh7DlvPeyxrhTtObVoVGGFCH3/J+y7yFwx24HvCPhdr5cQ0f8SkHFhr4r86P49pU87h+lNNRVg098x7VK0Glj/qh2Wn6PSDivB6epLUzT7WfXNCItqk/glQEgYB1xQxPWS+qp7+Rw4AetKbt2o5aGOX710WmxqT8B++IHMog/ufexQVU5NXq2lgG9+B1c1XEs/s4pE6I3MzjMjw1KVFqM1pSaL2/sFSNt/2FGXRxwBdTaPmrNXVA9KDgVQzbxI/NtxmY1/hG/NESgsCBgzgZ46Kca1wwFBgKxvPvt9/SWL62kfvQ2vbZnQbx5feYclUsoTDSl3pSq4gbo8hQKWt6I+5VLNxskWM8P2qKWPLrJtr1EkDyHX0vt7/tZ7xN8ktc0WXHkFXWMlhL7uRGgsoI5ww
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261022075727099003)(10067099003)(261102124527099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S2ppUFd3cytnMndsSUZaQWFIWGlLdktGN2p6SnpLZXV0d25ZTlJtVDZOMkVa?=
 =?utf-8?B?QWdPblVJUkZpMTNNMXFYQ1Q4L2JPYXhiR0p5cE9tTWV2OCtZaFFOT2t2Y2VL?=
 =?utf-8?B?cW9MUWpGYXV4eG5JVEh3TUl1R0xkc2FXbWhSQlZXeS9wS2ttbkFqMWZPbTZs?=
 =?utf-8?B?SEhLSEJBT3pPaHpzNEdVMFQvcmp4ZEJQOStLa29mcWJKNXAwTk5ueHhEM3Mv?=
 =?utf-8?B?elltR3ZMbXhFNFFqOVB5UlVJYXd2dmIwNWRHa252Z1BHcmhhVFNXV0Q4bU5P?=
 =?utf-8?B?SkV6OGEvdkdCb0hjd1hmdC9DWHdmTU1zYklaVURDNXgwMFkvcHUyeTNoQnFP?=
 =?utf-8?B?Y3RHZmsxWHlxeDg4QjdhN0lXUUJFbFB1Nmg3WmJEY3BMaGxaL3dLcEhLOEFR?=
 =?utf-8?B?cys0TGgyOWFUNE9XTG5GRnRZSVZETXlOTDR4ZGFnUWxPaHN0cnFQMFNpaDIz?=
 =?utf-8?B?NEVjRklUQUViTm1ZMEZab1FzeGxtNVJMYmlTL0cwa0hkcVRRdWtPaDhKdUNo?=
 =?utf-8?B?RXAvQzNSZER1OGtZeEtQbEpwQmdmSktWZ0NNbFJ6VDlzNFBVS1RxSWJsN0ow?=
 =?utf-8?B?Wk8rQ01qWk1CRjBIZ0NoSTc0eSsxZkJyQnBCUDgzWVcxY2xrbUNJbHFOWG0w?=
 =?utf-8?B?NWxZelE2OW1vUUxSdzdFamxSZ0VOSGtYZjBOam5LZDVPQVdoNjNrNkNxY3Qr?=
 =?utf-8?B?UHFIVTRNTFZJa0JjNkVSblFkYW9HYmVnTHk5MGZ3RmI1dklycUNsUlMwa01C?=
 =?utf-8?B?TEdMY2tjVi9xRDlHWmg2dFcvYjl4SUFMTFloS0w0b1dCVnlVZ0QwbHRKZEZo?=
 =?utf-8?B?ZllLSFcyaTloUVpQQTZQNWtvRU9hOHEwd2ZQVzhCaVhWcDM4VEl0ejBrcVE1?=
 =?utf-8?B?MytkbEwvMlVuamdoZFdoVU4rNWUwM1JTZFhwVm5TaFpKOVl4eTBHUzhEbklN?=
 =?utf-8?B?YUJVYnhGdW43VmFWSzZQbkFmcjMvN0xKeXMyRnVGMXk1MlF5Tnh3b1NzR2ls?=
 =?utf-8?B?QzY3d05rZFZDNnd3Y2FYRHdPRHBNa28xbCsyQzgxQkZiMG9rbVdMOGV2akhr?=
 =?utf-8?B?cWNTZ1g0S3VCNnJiaDd1ZWxWNkN6ckFVNFpqeVJpQVFyTVhmNmR2NFRlQjFI?=
 =?utf-8?B?UkpIbGZ5ZXkrcGk5NVpRT2NhNHpSNDRRYXhySVRpd2krMDF4Rjd3dm4wQ3RC?=
 =?utf-8?B?U21MOVZjOVZKcmh3WitnZ3Y5NFFJYURyMWg2ZENVWVp0NzZKQ3dMODBkcHh3?=
 =?utf-8?B?S1V6c0FaN3BVTHZ3TlNkeVJSR1FualRBOVVqYjNRUXhRdlkwSjhXczRKYzRJ?=
 =?utf-8?B?ekM2NmJENVplQ2pVY2hyODM3WHcxM0kvbUVTR1N4Z2FWUGdYa3QzZGNyMlFI?=
 =?utf-8?B?M3ZZeE91Q21ibHNMUjVhVmdzTkxlNlljVm8vOHdYS2dMYk1OM29uWUZUOSt2?=
 =?utf-8?B?Q1gyWGxZODFvWWxKSUVOOTd6dk52UEl2TjBNQ0lnYTYwYnU4dGVJMGorS0hJ?=
 =?utf-8?B?dDA1SEtIMVdudW5kZzdtbnlmRWgvMHJ0ancybWNVdVFseldaTGpHTWdlWEcr?=
 =?utf-8?B?VHJvSW80RDJGMjY5T2ZacVo1NGE0aVdoaWZMRG1lWEY0UGxmd0lHbENTdy9I?=
 =?utf-8?B?ZVoxVE1xWEFXU3ZUQzFHR1B0ZWJzWG9vZmlsVmNvUW9jc0Q0Yk5VWExGODNJ?=
 =?utf-8?B?cU5UelZqRGprRzFVWjgyZmd0VkxHRzgweXNmc1V5V05IWHZFSzlBR2FtUWlQ?=
 =?utf-8?B?Q29PdzY3eFJuSWExRTdjM1pwYTdmMnpRYmk4eGVQeGNkcHN1OWRzUnVUOVE4?=
 =?utf-8?B?OWtSckdta0pKNXBrcTRSWDIvREp1ZnFRWGwvdmtxZXdLeXArbEtPM1VnVW96?=
 =?utf-8?B?RjBMWUZnaE1NY1o4dDhOSjRkMUhMdHo1VDNOUUorZjVyM09iUS9aQTl5ekd3?=
 =?utf-8?B?bkhFc2gzMjFBMDNWQVExeGM4bjU1djhxVHhySnZHRUJIT2VSYWdNQ1Z6WUFF?=
 =?utf-8?B?b3Q3aWZFd2ViTU5lc2xYcGNjK1B3WFlxY09VMS9HZHdpam5KUXdXVnRaaE9J?=
 =?utf-8?B?SlJidHlwbWc2QVA5YWJXaVZuUldEeGE1T1kvamRZc0FudFJWaElSQ291UThi?=
 =?utf-8?B?RmtFK1REUEZ6Q2w4Y2t2Zy83Rk1tb3Z3T1R6dUExbVlsSitrWFdZM09vNHVS?=
 =?utf-8?B?dkI1SkJBa0Niczh4c1N2ZWI0UitaK0MyLzlwOFp2YWFMdC9Sa3BqT2FlRUMz?=
 =?utf-8?B?RHFvV2RxZ2ZiQUlKZjdOak91aG5sOFg3THladFRYQzJxL0h0eTVHNjdseDcw?=
 =?utf-8?B?eHdCRDlWNXVIUXNRVkwvT1Bpd1RGSVpkWHA4K2hNdHg4Y1g4bzJwUjQzT2po?=
 =?utf-8?Q?uV0Na71KebVblP8E=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <42F9EC2123891646BBC1AB51E93C2323@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: PszdFWNdRcrshjK1dxXtJ9F1sWSW27255E4P4QKAlvtmbMEEI0D6P7LRKl/mYkKkVuqT/8b+rXMSeYxuJPWeUIRxDfCP86JbY9ntr8yWqxBLmzDOD07X1RyoJOansAQsIhXQd8uR2lKbvEER++V8NZT8HmvNaiXDOAfAy5WQhGshHk836sY544cgpqtx6wzNKY8ovUuvdLRHTSbf0JDuqZoseZKn3y3ZSiWFd54c3NPR8Tu65JxBedJc28uljx9MpX1C6X3uF1H2xeMJj8eF4MPasEy4bnCPkaWWxTgg2PPOtKwSSFV8QiJiCiwJDg3eZZHUycptXavXcNONW5Vkqw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3268a38-588a-4e47-4799-08df5272133a
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 01:50:01.1537
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gr96wRfbAZobgNp9ulQMBMoJelKsIEXRo73LtWvsIsIa3i/YYciGg0Kf5fG3RKrhq0Q2+FBlp81H4fx8IkDS88itaMYKpOYrI5MDXE5wGGo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB894442
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE5OjUxIC0wNDAwLCBKYXNvbiBHdW50aG9ycGUgd3JvdGU6
DQo+ID4gPiANCj4gPiA+IFZzLi4gTm9uZSBvZiB0aGF0LCBsaWtlIGV2ZXJ5b25lIGVsc2UuDQo+
ID4gPiANCj4gPiA+IE5haXZlbHkgdGhlIGd1ZXN0IGNhbiBjYWxsIGludG8gVERYIG1vZHVsZSBq
dXN0IGZpbmUsIHNvIGl0IGlzIHdvcnRoDQo+ID4gPiBleHBsYWluaW5nIHdoeSBhbGwgdGhpcyBp
cyBuZWVkZWQsIGF0IGxlYXN0IGEgbGl0dGxlIGJpdC4NCj4gPiANCj4gPiBUaGVyZSBpcyBhIGxv
dCBvZiBoaXN0b3J5IG9uIHRoaXMgYWxyZWFkeSwgYXMgUGV0ZXIgbGlua2VkLiBIZXJlIHdhcyBh
bg0KPiA+IGVhcmxpZXINCj4gPiB3cml0ZXVwIG9uIHRoYXQgZGlyZWN0aW9uIHRoYXQgbWlnaHQg
YmUgYSBnb29kIGp1bXBpbmcgb2ZmIHBvaW50Og0KPiA+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2t2bS8yNGE3NTFkMTZiYTBkYzM3YWE3Nzc0ZGY1NzM5ZjM5NzM0Y2Y5YWNhLmNhbWVsQGludGVs
LmNvbS8NCj4gDQo+IFVnaCB5aWtlcywgc28gbG90cyBvZiBtZXNzeSB0aGluZ3MgaW4gVERYIGRl
c2lnbiA6XA0KDQpPaCBmb3Igc3VyZSEgU0dYIGJhc2VkIGF0dGVzdGF0aW9uIGlzIHRoZSBvcmln
aW5hbCBzaW4sIGJ1dCB0aGUgbGFjayBvZiBndWVzdA0Kc2lkZSBjYWxscyBhcmUga2luZCBvZiBh
biBhZGphY2VudCBpc3N1ZS4NCg0KPiANCj4gPiBTTlAgb2J2aW91c2x5IGhhcyBhIG11Y2ggZGlm
ZmVyZW50IG1vZGVsIG9uIHRoZSBwbGF0Zm9ybS4gSSBndWVzcyB5b3UgYXJlDQo+ID4gdGhpbmtp
bmcgYWJvdXQgQVJNPyBUQkggSSBkb24ndCBrbm93IGhvdyB0aGVpciBhdHRlc3RhdGlvbiB3b3Jr
cy4gSWYgaXQgaXMNCj4gPiBkaWZmZXJlbnQgaXQgd291bGQgYmUgdXNlZnVsIHRvIGtub3cgd2h5
Lg0KPiANCj4gUk1NIGluIGdlbmVyYWwgYWxsb3dzIHRoZSBndWVzdCB0byBiZSBpbnRlcnJ1cHRl
ZCBhdCBhbnkgdGltZSwgYW5kDQo+IHdoZW4gdGhlIGd1ZXN0IGNhbGxzIGZvciBhbnkgb3BlcmF0
aW9uIHZpYSBhIFJTSSB0aGF0IG9wZXJhdGlvbiBydW5zDQo+IGluIGEgdkNQVSBjb250ZXh0IGFu
ZCBpdCB0b28gY2FuIGJlIGludGVycnVwdGVkLiBTbyB0aGUgUk1NIGhhcyB0aGUNCj4gYWJpbGl0
eSB0byBzdXNwZW5kIGl0c2VsZiBhbmQgcmV0dXJuIHRvIGt2bSB0byBwcm9jZXNzIHRoZSBpbnRl
cnJ1cHQNCj4gaW4gdGhlIG1pZGRsZSBvZiBpdHMgc2lnbmF0dXJlIG9wZXJhdGlvbiB3aXRob3V0
IGNhdXNpbmcgYW55IGlzc3Vlcy4NCg0KVGhhdCB0aHJlYWQgaXMgYmFzaWNhbGx5IGV4cGxhaW5p
bmcgaG93IFREWCBjb3VsZCBkbyBndWVzdCBzaWRlIGNhbGxzIGFzIHdlbGwNCmFuZCB3b3JrIGZv
ciBxdW90aW5nLiBUaGUgVERYIEV4dGVuc2lvbnMgYXJlIGludGVycnVwdGlibGUgbGlrZSB5b3Ug
YXJlDQpkZXNjcmliaW5nLg0KDQpJZiB5b3UgaGF2ZSB0aGUgbG9uZyBydW5uaW5nIG1vZHVsZSBv
cGVyYXRpb25zIHJ1bm5pbmcgaW4gdGhlIHZDUFUgY29udGV4dCwgSSdtDQpub3Qgc3VyZSBleGFj
dGx5IHdoYXQgdGhhdCB3b3VsZCBtZWFuLiBZb3UgbmVlZCB0byBoYXZlIGd1ZXN0IGNvbnRleHQg
YW5kIG1vZHVsZQ0KY29udGV4dCBhbmQgc2F2ZS9yZXN0b3JlIGJldHdlZW4gdGhlbS4gU28gdHdv
IGNvbnRleHRzIHJlYWxseS4gVGhlIG9ubHkNCmRpZmZlcmVuY2UgaXMgd2hldGhlciB5b3UgYWxs
b2NhdGUgYm90aCBwZXIgZ3Vlc3QgdkNQVSBhbmQgbWFrZSB0aGVtIDE6MSwgb3INCmtlZXAgaXQg
YSBzZXBhcmF0ZSB0aGluZyBhbmQgc2hhcmUgYmV0d2VlbiB2Q1BVcy4NCg0KVGhlIDE6MSB0aGlu
ZyB3YXMgY29uc2lkZXJlZCBmb3IgVERYIGFuZCB0aGVyZSBpcyBub3QgYSBmdW5kYW1lbnRhbCBi
bG9ja2VyLiBJDQp0aGluayB3ZSBhcnJpdmVkIGF0IHRoZSAibGVhdmUgaXQiIGFwcHJvYWNoIGFm
dGVyIHdlaWdoaW5nIGEgYnVuY2ggb2Ygc3R1ZmYNCmluY2x1ZGluZyB0aGUgbGVnYWN5IGlzc3Vl
cyBhbmQgZnV0dXJlIHBsYW5zLCBldGMuIE5vdCBiZWNhdXNlIFREWCBjb3VsZCBub3QNCnN1cHBv
cnQgaXQuDQoNCj4gDQo+IFNvIG5ldmVyIGdldCB0aGUgbWVzcyB0aGUgYWJvdmUgdGhyZWFkIGlz
IGV4cGxvcmluZywgdGhlcmUgaXMgbm8gbmVlZA0KPiBmb3IgZGVkaWNhdGVkIGNvbnRleHQgc2xv
dHMsIGl0IGp1c3QgcmlkZXMgb24gdGhlIGV4aXN0aW5nIHZDUFUNCj4gY29udGV4dC4NCg0KSXQg
c291bmRzIGxpa2UgeW91IGRpZG4ndCBnZXQgdG8gdGhlIHBhcnQgaW4gdGhlIHRocmVhZCBhYm91
dCBTM00gYW5kIGRpcmVjdA0KIkhXIiBhdHRlc3RhdGlvbj8gVGhlc2UgZGF5cyB5b3UgY2FuIHBy
b2JhYmx5IGR1bXAgdGhlIG1ib3ggaW50byBhbiBBSSBhbmQgYXNrDQp0aGVzZSBxdWVzdGlvbnMs
IHNvIEknbGwgdGFrZSB0aGlzIGFzIGEgcGFzc2luZyBjb21tZW50IGluc3RlYWQgb2YgcmVxdWVz
dCBmb3INCm1vcmUgaW5mby4gUGxlYXNlIGxldCBtZSBrbm93IGlmIEkgZ290IHRoYXQgd3Jvbmcg
YW5kIHdlIGNhbiBnZXQgaW50byBpdCBtb3JlLg0KDQoNCg==
