Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411505;
	b=MyKtCPyrnmM7r5I0j6VyTBcS7DPpFp7cVu/Lm0KpczHu3ReUOlb9oKL8eicuFJxAXz3b
	 PV5wM/aDKzByaIrH91KHPTuACgElMmKMUQz1MaucE2gkcb7TuuNyKpIeouUzwsQ5WrkgH
	 5rappMGJhM+0bjJTjKV9Rf31CfRBBc55P53iuiHEksMwywL8DppkElzHw3y1Zsb3NOzBP
	 bVfa/r5JsbU6/V4ynDGPqoHq97lsWG7yYu5/iGklv+fuhy9BPTj4pymQPo6aJrP1vpEk+
	 9P70XZTnp2vn9QYSo0OyeH+tX25bOb1jHFuTU0VjYWa50y2N8anDBAlPUsU7Nghf0Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411505;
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
	bh=rb60RJDLf5yRUIrNRxXgHCCxu+yFb/7JMoVMDrcg8ec=;
	b=0T635toCoOWfOV7PMvGclM2U+bqtFmrqOrMjFlD5TyiCXFjjU/oWuJNR03cxnwMxX7ay
	 lzQGBRIXMSZt4JvVRG/8wr+Irz0KVw4qFg5hQwcR1UIOqQGdDQdfL9lNFkMMwyCZLKXMN
	 57LuglWOHg/CwS5usPAH7iy0fS8ykCnmtpKGIhb3hh08e/kSTOsAyVbI49ZG8l5EEe8zp
	 7rakaA7vKEZoJnSs01KRI+aQS1pczXz5p+EN9b7mdw6phX8jWX8H108/P+vlgqvb16aJc
	 j3krJed5Uyu+/HPhPA6wm0AFOvMBZ4+etjQOmUy8VSMfiCzsjUK/F+kzUE8pKjq8+gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BrZU9irr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA66606A32C;
	Fri,  4 Dec 2026 19:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA66606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BrZU9irr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411505; x=1827947505;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=rb60RJDLf5yRUIrNRxXgHCCxu+yFb/7JMoVMDrcg8ec=;
  b=BrZU9irrf8El8LY/v2f0hhcPstI2m4QWipdhmefWFsYFP9V7whTngTcp
   2ibn03vqs0k3WjAVRCoaJW9FNaiwJhxVbcPL7FjzgNbFRVbNmycyic8Jo
   P1ErhecMu6hRERAC+J7rbNcVtdoC9yreVncSXubk3Posaddf9hiBJAmxc
   O/TydVTGQ67yKQT9Rnu8oS0H7IV9AmoCIP2XYpozD5DgY3OXVAXemwUsM
   r+bsBX5RjvpWO9MvIlUAHxipbfwQ99blt7Qh5hQaHib/QAKt1NhKDjeEX
   5WQXNq6zdYo4UZLcv4VfOFMC5H4qcrrl9HH7rl1zMrGPI92L/ANXNwizO
   A==;
X-CSE-ConnectionGUID: tLgTAMQkRL+u5nNEBq1VHA==
X-CSE-MsgGUID: N0AToiIzSBCTmmItCi9ONQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5321834"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5321834"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:11:45 -0800
X-CSE-ConnectionGUID: 7audFBTzTquKwJQhWL0JYA==
X-CSE-MsgGUID: gvxqyDd5SHCQes/FNbKOng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5627890"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:11:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:11:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:11:43 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:11:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xrwpa2qHFCPgtjG3r7FZZq3vWdb1qiT+OssZzEqBBGgzxo6oglr+h/FsJ+YOqGonxpxwQr/qjEaUTuvH3VY8ZA5hlqKlhsot24c2GONFIz9BYf71R7xMGBKSS4iij+k+nI/ogZ0NcjoqIqgf4vCTxoZCCQPAOIwIRZPbKSg3Kx8GvBxezT9u9TkRbCEX54DZCZk6U6XtpE1hIqM/kQFN4nxh1uHpe+EgjYpGgOhB3757BqN0S5q0Wgc4eqAQfyxezrLSGYEji3WBJ9Z5yWgRNEokbGt559HUn1C5rd4yyoBqqTi3H3enuW/lMlkCWSen3erQ/Xk0TLseROndH1Q5MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rb60RJDLf5yRUIrNRxXgHCCxu+yFb/7JMoVMDrcg8ec=;
 b=i+3Dh8XQSOpS7FVofKU+hakMH+v2glGm9mtuRMthXnotJWOUEOvEU1dLU1xKxl1tXYKFwPNksuH7tnyA/SNjDZ22G7H82ykN+BjDEpn6V/SoJcqv7QuiFvV/VFHbEkR7qibXdfJibUePuHIsNNdHpDZqY6bAire7cmMUmqsGoFEu8PPh1P0u/gXTIFLinJ+R7DKDdviemQPdAqTB93uR8JzpEByvNzGM01nqWfsF0t8hT6LQzbJs5RYXiObej9U+v9JEUvbDTWvxhAc3UTyl7Rygbacu2xMjFG1ef7ZXZCRxVlHrrMggj6jvrUAmAnE9ECji90hEaNfrKMao9lOEgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by CHAPR11MB9632.namprd11.prod.outlook.com
 (2603:10b6:610:301::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:11:40 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:11:39 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "jgg@nvidia.com" <jgg@nvidia.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>, "kas@kernel.org"
	<kas@kernel.org>, "binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"seanjc@google.com" <seanjc@google.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "mingo@redhat.com" <mingo@redhat.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "tglx@kernel.org" <tglx@kernel.org>, "Fang, Peter"
	<peter.fang@intel.com>, "Gao, Chao" <chao.gao@intel.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>, "Mehta,
 Sohil" <sohil.mehta@intel.com>, "bp@alien8.de" <bp@alien8.de>, "Maloor,
 Kishen" <kishen.maloor@intel.com>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>, "x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v3 0/8] Enable DICE-based TDX quoting
Thread-Topic: [PATCH v3 0/8] Enable DICE-based TDX quoting
Thread-Index: AQHdhBxTbe6zjornyEKe5OBDckaQ4bdNNYuAgAACKACAAACiAIAABgUA
Date: Fri, 4 Dec 2026 19:11:39 +0000
Message-ID: <ea6e38329928876e0c2d7a78991a8d4f69431ad8.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204184007.GF1691862@nvidia.com>
	 <e289c7d89ddd45a267e83bf2212c22aadf98a9d7.camel@intel.com>
	 <20261204185006.GH1691862@nvidia.com>
In-Reply-To: <20261204185006.GH1691862@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|CHAPR11MB9632:EE_
x-ms-office365-filtering-correlation-id: 155756af-19bd-48de-9ac5-08df523a6cde
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261021123027099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: glZUKrmOme2uS7CPkNdJUTzgCRCffxYwYyon1i1DbUofUcpEO+pJ69OApAsMQsSl2dv/w2pVwQOwHjSEgV1VU8QC4uZCoy8QLfo4hZX4qdzbTcuuvZt/5XhOlD23ovHRNxE8SlLGql3tpuDEkBWIdaqemUdqPtJ5IzGGpdc43aDR+XTFb/hImgdpidhnKnkjyFm4ItR4qy+EcEsoQ3jc8s3CzmM+bx8Lk8pRDnZH6fR+aJIgJI2SqvHy5GMA8AXBheZL49t/QPcDcuxr69MLxHIY8RDKLYT8+hKQwl6PjrKnRVO6T9r1ftnpmzGZRFjNn/Gj/WMjeluUioxcmznZ4pAUr0gCKGPAVc7OdkRGmYm0ymKj7KLqFMTQXSscrmLsMURCR72HEXcN7qu4XAhzCQsVgYf13vM8tqXDPx7hbdgRuT8V90yaew5c9E3W/ub56OmCkSrtyycd38SUaSJE4mqv8RBpX496uYBYb+GTYY/e8jJTMF8vbd4HNcgqYWCSlNSnLk71A8WMa2S7Qd9qatoCd9X2gSEh6T3k5S5+XBlQVfqvTmNwYVES0MI6w59cBI6lAfOgqyx5Ww+20fdH/hHCk86aia0sjzijakYVaig/E+nYbI9ZIHZosk8Ee1kH0xYsGio+BpOWX60OrU95B+ppzsZz3noqjWMkYUONig0Pb7JyKGFwQV+KESLMIQPi
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bGFOVWEyR1JBWlVBZVlhdVVZbnlvdWUyZWlkVlEwUjNpUmJpTnpHQ1pheDRQ?=
 =?utf-8?B?RHlKWUlMZi8wQ3pPUGtqRzdRZnNwZlMwSEs1MVFoYXZzMzZGMXlYd3drUE9Z?=
 =?utf-8?B?K2ZROUNOWVVLRjQrOTNrM0NMSFE5di85bWxrMEhUaGJtSlhDOFB2d0p4WlFF?=
 =?utf-8?B?TmEyK0M5UmdQMVh4L2VxU2FBdXAyMFIrWWxYY0NNRFJ2YWhLckpsdFVBbjZv?=
 =?utf-8?B?MU1TVkJHd1h0ZkF6ZWJGNzRybDdCR2ZOQTc5QTlaOVRqb09lVnUzcFI5aGgx?=
 =?utf-8?B?aHhWR3BNOE8vMlF6VzBzY21oTWx4YjNPZEY1U1hEc1cwWUZ3dlJ2M1RWRW5T?=
 =?utf-8?B?OEdzUitOcjFqT1h2N3RFYTBodjI2eDZPTG5teE9Oa24zYVFVdnNpWXB0bnlp?=
 =?utf-8?B?RFJYVnJSREN4NndHandtdXp1U3cvQklzeXQyUmNMQit2UWxLRlBOOUZFL0ZL?=
 =?utf-8?B?a3lPbUZZbUFpN01CeDBMa3N1S3BJMWRQdVBGK0htbVdyM3A5c1Z2cGc5TGpT?=
 =?utf-8?B?R1NXeEdtQjRxeERYUDZLcXVwVEZnWkw2QmFBeGdMWldJUEJ0REdHWm5uYjQz?=
 =?utf-8?B?NEMxVGZTMEV2dTBZUlpZR1FyaFppK3RxdTFCVDBEanJTQURzZEtIUEc1L3VP?=
 =?utf-8?B?R080Ymt1OUEzc3dMeGxLWkQ2enRXOXVmV3JSc09XZ3BvRFp2RFdVTHBXN25l?=
 =?utf-8?B?ZHZrNmRVVVRSWUZUZGsra0ZnWXJubGd6M2MvYnVDeExxUlRMVFZWRGk1ZHJk?=
 =?utf-8?B?ZWw0azJKdWp0QTV0Z2Z6RjFoYkM3VU1sUFVhL1l6b01wSnBTcFVOTjJFcm5r?=
 =?utf-8?B?SmdLQ0tHTTNuOGg5R21tK2l0Y2pOTHIvTVFUeUlxQjdQdVZ3Q0pVdHBsUnlI?=
 =?utf-8?B?bWxHK2RMNEZqZ1VNeVR2K0x3OGlEa3ZOdWVnb3d5NDd3TngwL096UDV1aG1M?=
 =?utf-8?B?SktWQUs2SEIyaXY1UGtyMUpCZTA5SjlMUHBEN1JGNFl2Y1VPbUF2QkJHWGQ1?=
 =?utf-8?B?WTBvdU9wVWQ2V0owdzJyZE9Uai9Ka0ljMHBKcXoyRnVyd3p3ckJ6MkxlcnVF?=
 =?utf-8?B?WTRhdU13a1g4dVlzSTcwMEg4aldpWTg1OHVmaTFmQThSdkNLN2VTRmw0aWdp?=
 =?utf-8?B?TEk0UFBIYzVyclNkTE1mNEFIY0lmVkd0N0JZcFBJOGl2UjVsS2ZScXBWOXZt?=
 =?utf-8?B?Ui9OVGVFcFlWT29YWkQ4YmRVNE4xOWdOUGF1MXBxMmNlMlRDQlJTU0xWZ25S?=
 =?utf-8?B?eDZSeERvem5Id2RaUS9LZWpEaDkzNVpuTHJBQ2Rra1E4ZlE1eEV1d0RXZHAy?=
 =?utf-8?B?MzlrQ3NhUUc2VG4wU0sycEtiT21hUXB1a3U4Q204WHY2L2ZXWVpHY2tTODZW?=
 =?utf-8?B?VUprcExVZFI1Q2lKdnUrTU9lem5ZMDROVXJ5dXMrcjBsY2grVENuOHNpUUZz?=
 =?utf-8?B?VW12VWQ5ZFJsU0ZkVUVpRHZSbnAxWnI4dHRMNHh1ejQ4QmVLb1NRY1A4anV0?=
 =?utf-8?B?YnlhMHByd29JR2g3cC80a1dZNFB0a0VNSVE3b1RqemZwSTZHdFRLNjVOUmdp?=
 =?utf-8?B?UTNydlQ5eXpwRncyYUovRDIxRWJpTHFWYnVoRzl6enkyR0k0dzVFM1Z0T3Ro?=
 =?utf-8?B?RjRuUmNGN0lvUWhiSzBLKzNlQU00QmRNeTNha1h6VUYzbVNObFFJN2ZLdnRp?=
 =?utf-8?B?c1R3aStCYWdYTm15UGw1UmUrbS91dnF0QWtKWTVFd1o1TFhnVDJ4UFd4Tm8z?=
 =?utf-8?B?YmNWYXkrMmFTcVV1WWw5ZkdiYzlXaDAvQXFCR0J5VEsyWmxVVzkzK2JoSXNN?=
 =?utf-8?B?M0lsVURQRW9NNDJxUUQ1bTRoTTFCcTczdmx3MEdnOWpMcmN4Zy8zeW1ISHhC?=
 =?utf-8?B?a1pscWgzRFMrcVFOSzYvMnpGa2xTbDcyWUZVeGJQMFNrUHNFZmtrbVJNVzFM?=
 =?utf-8?B?TWo0aDJoRnVnY013WFptRFgvVzBHWjdYR3lsTWo3QWhRTGZWVzFpNjNuOGJ3?=
 =?utf-8?B?VUdUdXd5Vmx6MHc0QTNuYTNFb0k0aWIzOFVtaFJhWTBJK01LcmROdUlxbDRh?=
 =?utf-8?B?aExCL0pSUW1YZFhpOW0vaVhjUVgraXFKQ2Q1QWl5VldWS01BeGFPdU1pVGJ3?=
 =?utf-8?B?QVMxNTBLbVFCZ1RQaWFxSWNLZHNoMWExYVRKbUsyV1hhNHRrWk9Hdk51M21Y?=
 =?utf-8?B?eVMveTBINjVqT0V5SzFEQVRpeGNqNVFodE0wSXJMZ1EwSzhWQU9XVk5zM3BH?=
 =?utf-8?B?N0pPSkFGMnU0Qnp2U0dqR0hTNE93RXFRTTlVVHN0Y1hscDJra3pXMFduZGtU?=
 =?utf-8?B?QTF5dlhiVXJKc3BqYlJsT1JseWs5ejdzcVgrbDZxdUdaL2twam9UL3Z5dlkw?=
 =?utf-8?Q?mf5GAVaMUWWJARt4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CCEE98B90792EB4E88F52644F9C261CB@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: lvE5PbO71OkETmv5h2FfCa6qvF97qj1XA6Abfo/ujUZQb+fCrGK/pPiS0Kw0m67f/2zJveNajnfjW2Iis4tsE8dJIuNRJnUcUtH7wfDDsT7ooUxvabFrQekFQm1ok6ol+oauzWmaqS/ATDpgHub9V1u1tDpYIJQgBVPX88/LXJNWfjMIYymCW5eL1ig8LeWFXrkDsbfq2AHCjLwFJ/ynQ3jcV8PWpI58vqOL4KLWAKWH5tOqhGLJVrz8G8raniNTTs/aI2/B3eUnocU9KST7Cb8OeJcLIiVEWrQsATENTgyqJEBfX0APQMy7IuzaxEhHJm/2dhHBQb/KXQtyi3iLrQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 155756af-19bd-48de-9ac5-08df523a6cde
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:11:39.7380
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4aB/EB4Zg1F/df9j6wAZyen7cCB5m3hMGhnFKelrAHqbki8XZyDIKJ6WVdLb3qJB9FYe4Ch/mn5dPIls3pALUbsC1MAGSy0NERCyaPupmRA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9632
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE0OjUwIC0wNDAwLCBKYXNvbiBHdW50aG9ycGUgd3JvdGU6
DQo+IE9uIEZyaSwgRGVjIDA0LCAyMDI2IGF0IDA2OjQ3OjUyUE0gKzAwMDAsIEVkZ2Vjb21iZSwg
UmljayBQIHdyb3RlOg0KPiA+IE9uIEZyaSwgMjAyNi0xMi0wNCBhdCAxNDo0MCAtMDQwMCwgSmFz
b24gR3VudGhvcnBlIHdyb3RlOg0KPiA+ID4gT24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTA6MTg6
MjFBTSAtMDgwMCwgUGV0ZXIgRmFuZyB3cm90ZToNCj4gPiA+IA0KPiA+ID4gPiBTZWFuIHN1Z2dl
c3RlZCBkb2luZyBhbGwgb2YgdGhpcyBxdW90aW5nIGluIHRoZSBndWVzdCwgd2l0aCBhIG5ldw0K
PiA+ID4gPiBURENBTEwuIEFmdGVyIHNvbWUgZGlzY3Vzc2lvbiBbNF0gYW5kIGEgZm9sbG93LXVw
IFBVQ0sgY2FsbCBvbiA5LzIzLCB0aGUNCj4gPiA+ID4gY29uc2Vuc3VzIHdhcyB0byBnbyBiYWNr
IHRvIHRoZSBob3N0LWJhc2VkIGRlc2lnbiBhbmQgcmVseSBvbiB0aGUNCj4gPiA+ID4gY3VycmVu
dCBHZXRRdW90ZSBmbG93LiBRdW90ZXMgc2lnbmVkIGRpcmVjdGx5IGJ5IHRoZSBTM00gYXJlIG91
dCBvZg0KPiA+ID4gPiBzY29wZSBmb3IgdGhpcyBzZXJpZXMuDQo+ID4gPiANCj4gPiA+IFRoaXMg
d291bGQgY2VydGFpbmx5IG1hdGNoIHdoYXQgdGhlIG90aGVyIGFyY2hpdGVjdHVyZXMgYXJlIGRv
aW5nLA0KPiA+ID4gbWF5YmUgZXhwbGFpbiBhIGJpdCBtb3JlIHdoeSBJbnRlbCBoYXMgdG8gYmUg
c28gbXVjaCBtb3JlIGNvbXBsaWNhdGVkPw0KPiA+IA0KPiA+IEhlaCwgd2hpY2ggY29tcGxpY2F0
aW9uIGluIHBhcnRpY3VsYXIgYXJlIHlvdSByZWZlcnJpbmcgdG8gaGVyZT8NCj4gDQo+IFdlbGwg
dGhpcyBlbnRpcmUgOCBwYXJ0IHNlcmllcywgYSByZWxhdGVkIFZNTSBzZXJpZXMgdG8gTiBWTU1z
LCBhbmQgYQ0KPiBWTU0vaG9zdCBBUEkgdG8gY2FycnkgaXQuDQo+IA0KPiBWcy4uIE5vbmUgb2Yg
dGhhdCwgbGlrZSBldmVyeW9uZSBlbHNlLg0KPiANCj4gTmFpdmVseSB0aGUgZ3Vlc3QgY2FuIGNh
bGwgaW50byBURFggbW9kdWxlIGp1c3QgZmluZSwgc28gaXQgaXMgd29ydGgNCj4gZXhwbGFpbmlu
ZyB3aHkgYWxsIHRoaXMgaXMgbmVlZGVkLCBhdCBsZWFzdCBhIGxpdHRsZSBiaXQuDQoNClRoZXJl
IGlzIGEgbG90IG9mIGhpc3Rvcnkgb24gdGhpcyBhbHJlYWR5LCBhcyBQZXRlciBsaW5rZWQuIEhl
cmUgd2FzIGFuIGVhcmxpZXINCndyaXRldXAgb24gdGhhdCBkaXJlY3Rpb24gdGhhdCBtaWdodCBi
ZSBhIGdvb2QganVtcGluZyBvZmYgcG9pbnQ6DQpodHRwczovL2xvcmUua2VybmVsLm9yZy9rdm0v
MjRhNzUxZDE2YmEwZGMzN2FhNzc3NGRmNTczOWYzOTczNGNmOWFjYS5jYW1lbEBpbnRlbC5jb20v
DQoNClNOUCBvYnZpb3VzbHkgaGFzIGEgbXVjaCBkaWZmZXJlbnQgbW9kZWwgb24gdGhlIHBsYXRm
b3JtLiBJIGd1ZXNzIHlvdSBhcmUNCnRoaW5raW5nIGFib3V0IEFSTT8gVEJIIEkgZG9uJ3Qga25v
dyBob3cgdGhlaXIgYXR0ZXN0YXRpb24gd29ya3MuIElmIGl0IGlzDQpkaWZmZXJlbnQgaXQgd291
bGQgYmUgdXNlZnVsIHRvIGtub3cgd2h5Lg0K
