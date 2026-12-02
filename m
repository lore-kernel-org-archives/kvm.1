Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242405;
	b=td/e+3o8/bY8zQhaiW3YuMtfLIf7L5vTkrgeFN5fPyvz3mKXyp/YL//Yi8ok0pMGGCRm
	 dY4gtwN/tdbYCemEUL0pR73pMV7iWfurA8tiLDASDvZG+TuS2+qM+GfhQv1rrG4RXlDjD
	 oYYYTfVOYXmRKOhokka178+oHOhUnMYsqbB3SUAzRw7l2xcrU7AigFHhLFLjjTkMCpgKT
	 xIWQAblfoisW9Knwr6CZaGNs20zcphm2jAsaGIg8H2wmkFVYQOZhZ++wJF42vUHL3Ru/l
	 AAmuy8vrjOi+rcOGrokIsAeoH+tWPAu/mSrxoaFufotTplpUFlAV9CE4J0ewifJJcvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242405;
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
	bh=vlVfmExUUtKFDdZF3Hss3uAhZjqoQI14n8nXCOPaLiE=;
	b=JYN1Dj8PY5JRoBBxzWQkVAEoCQYCzkrKksDKgktfIq5xi57inx+l/KpcKC6nnPnZWypw
	 l343qIf847fDE7UnjYwKs5aolSxbgJI6E4K9Qqd2nCDMPk9N4AWikbQ7KYp2DfBJMvA8x
	 FbRwTDXUfdX/HumPHuIQeVtJ/+6w3U+jV8MdQ/XhEe/XDO2QbfPYwKyZcDtLMISN/QzSl
	 kn4m+wAJwqfc5Gbfd28266zsjRlf2iw7aurpEyM3BikDLvBGD5UEH+UnzX21PVqDMSiYD
	 y1kG/flP5KdodDqDRDvS/5TNyjoGtbyCnW6Dmb2JJ+JYOJ7vYxTW6KeExWeZQu2AoeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGg5y+me;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD32606A32C
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD32606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGg5y+me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796242405; x=1827778405;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=vlVfmExUUtKFDdZF3Hss3uAhZjqoQI14n8nXCOPaLiE=;
  b=XGg5y+meyp7oXR4o2BNp4rt5/TZtxytoGFYvwDAqXHHPUI9yIe/G/+2w
   7WXhcCOrkXZep+LMmFwO9MmqFftI6s+PY9h/IRANeciFvJnl9WLsv+4fA
   1mG4AS6hbKSgLt973iUSoHrPm9rcgjOnnLA70xa86qFZxSNQ9nek3BIQA
   6QmDUN9s2X21yd+d9gdGPMPFnsyMqNPHjx2qhRM9Nl6IBWcpRaol6SmV8
   +0Pfp2zqetxulr4bd+u7gQd/n+4b09wyMUMiJVcBxC+47WRZjb868S6UR
   7GxJ+bxLZTghw3nPZh7nUuBZ8onyhFywwMO0Xr9tpCPgbnosEZMG/3Eby
   w==;
X-CSE-ConnectionGUID: pHBn8pbsRaOCCTCAhGEq+Q==
X-CSE-MsgGUID: k8eSAcAVTA+F0cI+TkhYKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5224669"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5224669"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:13:24 -0800
X-CSE-ConnectionGUID: sJOYYkwXQBuNu/wx6jpBJg==
X-CSE-MsgGUID: NM61nNB4SC+rindK4YrOrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15589580"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:13:24 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:13:23 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 12:13:23 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.69) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:13:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hgzyka3Grkk2ohVjwWZ3b1maE2EFSo3qE2jS37Ry0yPnThyjsBIBnGimfPQBmSWIanOAEqHrUvI+Yfm5AMwsHXotHOO6dbZKdr6lksh+vRFdnIfFZXJ4eQDekwaeGP2ce3GsgTbgPzyMi7E71WmXTpBOqhfy5CszkIIodbt28R3fJAJ+4D80Jd+Jg7npKXagfD8hntnVwJUtpteDQCdp1PKGvfo34wHnidm20slMrHBjs2iKqQjOS0VafAtHxxhLSs05xeqyLhpZ5gpS4pYy8SBvqXxnM8b6/u2shBuM5+Rs2ushCtl6OqrpAMxcABUv3GAmTrv5r+T75eg5rsOxGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vlVfmExUUtKFDdZF3Hss3uAhZjqoQI14n8nXCOPaLiE=;
 b=tsCuQqmqNG+lIGqIln+593PE1TWbPY7M8PdjAyCAtPzrftiZtAyZcnItbsmo9WT+ArroND1Bgjq6YdCfu7/1n/IH3SPljEVn1hLfan/me21/lhqARCRLLC/DGCwJyrN1Pf8Zak5MZcnM3nksd8FcyaW9YctzpP6PjS99uW5p7M/eqaziQ7jurfeuYVY7A4lrccWpqzNP5dESxdMtnp/Adk7knWbg5IjbiDCDPZX6yPHTA9om8zi/6aQninHCSlH/AYg0YpXa0PdoyZmlYuM11c0Hj50suVaU+iLV0VoIOw4ZEq3pVPPvof3rmCiQ9Z7+fR6qCGBTroQ6dqL7BpBv9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB5162.namprd11.prod.outlook.com (2603:10b6:806:114::22)
 by SA9PR11MB587430.namprd11.prod.outlook.com (2603:10b6:806:a5::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 20:13:20 +0000
Received: from SA2PR11MB5162.namprd11.prod.outlook.com
 ([fe80::70e1:28f7:f440:ff0c]) by SA2PR11MB5162.namprd11.prod.outlook.com
 ([fe80::70e1:28f7:f440:ff0c%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 20:13:19 +0000
From: "Verma, Vishal L" <vishal.l.verma@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>
Subject: Re: [PATCH v6 2/2] x86/early_printk: Add earlyprintk=tdx to drive the
 UART with TDVMCALLs
Thread-Topic: [PATCH v6 2/2] x86/early_printk: Add earlyprintk=tdx to drive
 the UART with TDVMCALLs
Thread-Index: AQHdgpe6zRX8ETHCzEGsHBs1zV8w27dKLI4AgAABZgA=
Date: Wed, 2 Dec 2026 20:13:19 +0000
Message-ID: <d9bea4a190db3f7ed03a9324a8eb1a53363a7488.camel@intel.com>
References: <20261202-b4-tdx_earlyprintk_tdcalls-v6-0-779b5ae3a85d@intel.com>
	 <20261202-b4-tdx_earlyprintk_tdcalls-v6-2-779b5ae3a85d@intel.com>
	 <sashiko-outbox-246577@kernel.org>
In-Reply-To: <sashiko-outbox-246577@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB5162:EE_|SA9PR11MB587430:EE_
x-ms-office365-filtering-correlation-id: 7ff9304c-0aa9-4fd4-8520-08df50b0b540
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: 72pc7xPu1IflDMPAyxGIachhxl0b30W6kOJMzpsGabNQOXZ2k+yQVcJ8noGzzjBoe2LOr1PZV5H9rTVJaOyj94QhGAqXsFga79kVKNlwKgDGFwNHRYgeyn9xDmMNLpdZTiFvhXNF7pLyyu1R1vsd62QtjvptSu8+LLe2PIfJKgVQyGlwsN+RfD4VMOPL/R/GW0wdVBFSezAVPNZW+a4Fg2CWW6r49y3krhRWQw3OZp03GkKrlfpsnxKiT03W4J6lpRJ8cMFYku4aB/Z8Li9WYGwnAusvhGH/9R7x801xKDT0nzuPZS0zCgVRDwP2lbTnpWuwfX9ONhj4MHCPxWDTQXtH2HGS+6J7Pu4y8WPNiJ6zIunqZMHQ5moC//92krnJVaDeRf7wF5BevWGTZVMfzLXOeuVH/Y2MlAD82b0REQCQSiefcKTEx3K+pMy6OYr73hI/lAS/HBOI6BNUUxN4QvsChi4e+XgWqx9UodUjVM9MZHJ0lFbJFSglLNkXG42dR20lMoGHXzYNqsIsyfijqRTnkbsr91R1DW68wwGHFi/dSXk5ZaCzSeaD4xMIDUmB+WtyNrTQ4RngeXvvsxtiIChOYXkm3E3IeaGPpganSJ7SR5FIhpAUnIk2jfVx4mpKch6xK5Ikk68QdNQzsouvT0LzyOYSOBIzCV0/AdHAWdPDmc8dpiR6MpBk94myrPR+MDp0Qsi1Lp1HVNBp/lB8SDL2x8Bu7ASGM9sCjM12mCs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB5162.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MEFObFJMVTFmZXl1UysyL2JzZktSZDdHZVJnVC84Qi9vWVNUNEtPUi9TRkF5?=
 =?utf-8?B?Zy83aEV1bjNsRXFtakFOVVlsYld1UmtLKzNkdllkN3p0YUZSeXRRMUQxUUEy?=
 =?utf-8?B?QUJVWkYwdnYyR3ZNamw4SmJ0ejBLUTBPdlR4WFIxMnRGTEhRRktlSjBxQUpW?=
 =?utf-8?B?T21HZGNsZXA5cGxMTHJnSzZvVHdjWVZFMmVhcEFrVFNaODEyQVdMNVoxUVNs?=
 =?utf-8?B?SXh3MDdvVmhPSE9SL3ord1ZUSWRIWUx1Q3pGclk0KzFKSHNXRjI3R1poWW9U?=
 =?utf-8?B?WkdtRGloN3lOVVpqWmd5Qm4wU2toL091UkNHdUswZGdMa3dUclRDK0hpN25r?=
 =?utf-8?B?VmhCMkY5MHhXTUNNL0dhVHpWa05HNEhPV0pQbGg2bjUrWFhSWWVmem5DZTRm?=
 =?utf-8?B?MVBJUTBwazgwOVlnRmlVdDR0OGFnQ2hCNEUwQjdSSEtxai9qank4STdUV3pj?=
 =?utf-8?B?STJ1TFJRbmdkcUxYRi9GUTFYVFAwMkJkS1Z1TXMzYVJqSXhWbDlEOWx2Wjgy?=
 =?utf-8?B?OTZyc1dhSlAzaURET3A3bHlBS09PM0hnT0ZSaEs2SVlIYWZDZC8yMWFFSi9I?=
 =?utf-8?B?d0VIR1ZnS3lnMDdzRGxVck9nQ09wb1dyU1VybEdRWEY3cXNxYk4rVDVNNWRN?=
 =?utf-8?B?ZmdBNk8xK2o4SS9hbGhKUHE0WWJ2SFVSR0ZhKzh1SDhqK05SYVByeFRFRjFV?=
 =?utf-8?B?OGdlRjhBdHY1emlqL2xBQWVOUFYwcGZidGs3ZU9mSC9pSVl2Yy9PWGV4OUJM?=
 =?utf-8?B?TWVQd0VJQnh4bEMzdm4zMEVmajB2ZW5HYmtlZ0FVVGhDZVR1TkdDUGhzYjdj?=
 =?utf-8?B?Nzh3Vko1bnZyb0I5MVF4blE5WmVvMFZxYlkvSVNEcmZHSnhWQTV1NG5zdGRt?=
 =?utf-8?B?SGs2bWIxVW5wYitFdVRGM0dicnR3OVY3bllTSHVKRm5jM1JBclM2UnQ4Q2tE?=
 =?utf-8?B?azdmNVk5dzh6UXhaK29IMW41N0oxSG4vNmV5ZjlJaGgrek5SR2R2V3E3eXRL?=
 =?utf-8?B?QUlRRHN0Ky9kNzYwVk1MSkR3TTVTdENnMk1PNjE5b2VJRXI2N1M3OEZQSEtz?=
 =?utf-8?B?Q1RxOEJpTlhtaktZVVlCOFY1UCtPcGlrUUFUa2MwalFhSU0wcmYrZUhNdjgr?=
 =?utf-8?B?K0xlTmtaSXZHb3pxUU1manhodEkrZWFzUktRaHhxVEpab1plaUJtMzcwSGJH?=
 =?utf-8?B?THl1azdVRW1XVTQyZXYvMXhQVHJYazM3WU9MQVF3YXdQTXQ1Y3dCNlE3Q0tC?=
 =?utf-8?B?MWNQU3NPQVRuUGdlRFNWQ28wcFFpL2ZWRHlIOS9tdEVXOWtoVFZTTFVpRUkr?=
 =?utf-8?B?MXpWTEtaMGtFNUZZZ3dWd1JENVExT0IzUWY2TUpTWXBZWWVSZWRwSnM1MEdi?=
 =?utf-8?B?UXUyTzlabExEMHNyOXpUVmEyaVNoRlZBS3lMdSthM01LWFBpNFBUa2ZPNDFu?=
 =?utf-8?B?Wlhoai9lOGI0REZRanplR3MzMkdOenJQeTRQRzlCM3NWTTVkODBHdGE1aXAy?=
 =?utf-8?B?dkpocTBFb2xPTzNjL1pibXV6YmE0KzhRLzJPc0E3bmRLYkljcGJUZWhUank5?=
 =?utf-8?B?SE5MRFBYaEpWK0JSTDNtcFZmMm9lREVaQUxUS0UvbW9jZ1E2VktqaU4rNEhC?=
 =?utf-8?B?QlgrWXJGUWlkMmVTU2dDaS8yZWRDSytmeXZ2R01FS3U3aFFTRkUwQS9lZ1NP?=
 =?utf-8?B?VEw4Q0lXTGlnMDdtdjREYUs2K0RwT0xxaHdPSWZRTEovampxWGcwNzRTV2VF?=
 =?utf-8?B?cU13NG1tOVhaZG92STRneC9CeG83Q0hXbkMySWd2dFV0cG13bi9KL1lCU2ZK?=
 =?utf-8?B?ZUdMNzZBa0wxNldjQzBzdWlFa2VWZXkyd3JCeUNwcXRsT1h3MTI5OWxvdGlr?=
 =?utf-8?B?YVVZOU0ySGtRNGVhcEthWGM0dmMydCtma1BwbWhtZm1QN2gzUTB1YlNKampa?=
 =?utf-8?B?V0xQZTJMNzFXL3NobFk3cHhHbW9tWkxuSytZSW9WZHE1VTlnQk5jSXlyY0tI?=
 =?utf-8?B?azVXUStWVFdxTTRHZjBpbFNBazUyNTRrQVFmd2dHc3hpTFZlZE10alh6SE51?=
 =?utf-8?B?dGRFZkViYk5oclBtK2FKdEJuVWM4YjdDMnpUVk1RY05GYWVaTEhRQlZ6SWdp?=
 =?utf-8?B?UVVSaU02UmVxeFJsbDJyNFBWSUppTGpvUnpaZHBocWpkL2liKzFDNFcvWUxl?=
 =?utf-8?B?RGdOb0xlOUtTS0dXdGxaRlRQZTU2MmRld3dhYWk5MkdGU2I2WWh0NVVISXVY?=
 =?utf-8?B?bWg2YnY5NG9JTWMrOFZqbE5hUjBlL3pTelVUMHc5ckRLaWJFd3JSekVJcTVX?=
 =?utf-8?B?d1NTQWtzV0N6NVQ0bFRKU2NPcEVGaUM2c2plVzhadWNkZHczRU16UFM2OVRB?=
 =?utf-8?Q?+7sLJ+oq5rrtmlIc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <606B02376763AE489D0004D10E04132B@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: QuqyMuwxg2jrF4/vYjMM1zs3E4BHoiZzr0tn89DPLIVYSXq2sVOjdAZEWkszH99JWgSphrJ0M9khweQ4Ww1jCmG9MQm+W0CHrECrGWFrLXOZOSY9gYHrm0dEXv1KX7/29Ah9heR8jzCenZ0KwACmoNwWu09dep4xhSuag+GNkrf9W/0PP5Zsw5Gsi5hR80tlrbK53CUZ7k9HK0HBbhZ6c4y9omoZ/B4nyudUMJhkf/SK2dlr1PdtJwOyMNuglxjKlw9Cg4e2Qxcr/1lXestt4qwR7mrKrn1kvqbR/ifkDvDnpFwbffGWph0920pW045wRf7u3Ct3QwZNGZH6ZtDKCg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB5162.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ff9304c-0aa9-4fd4-8520-08df50b0b540
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 20:13:19.5069
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JwQbcZvip9FgLFLpW2T4jGphYzmyferyVK28SIurEwZMtpH5DyKb9CCcTu235kg9s3GDIpr6W68fCsp68vHpqGwJS6h1Sk2NJh3yIbpaLCo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR11MB587430
X-OriginatorOrg: intel.com

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDIwOjA4ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAxIHBvdGVudGlhbA0KPiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gLSBbTWVkaXVt
XSB4ODYvYm9vdDogbWlzc2luZyBlYXJseXByaW50az10ZHggc3VwcG9ydCBpbg0KPiDCoCBwYXJz
ZV9lYXJseXByaW50aygpDQo+IC0tDQo+IA0KPiBjb21taXQgNmU5OTNhMTU4ZTQwYmRmOTlhOGM0
MjBhYmViZTczMGUxY2JlZTBiMA0KPiBBdXRob3I6IFZpc2hhbCBWZXJtYSA8dmlzaGFsLmwudmVy
bWFAaW50ZWwuY29tPg0KPiANCj4geDg2L2Vhcmx5X3ByaW50azogQWRkIGVhcmx5cHJpbnRrPXRk
eCB0byBkcml2ZSB0aGUgVUFSVCB3aXRoIFREVk1DQUxMcw0KPiANCj4gVGhpcyBjb21taXQgYWRk
cyBhbiBlYXJseXByaW50az10ZHggb3B0aW9uIGFsb25nIHdpdGggdGR4X3NlcmlhbF9pbigpIGFu
ZA0KPiB0ZHhfc2VyaWFsX291dCgpIGFjY2Vzc29ycyB0byBkcml2ZSBDT00xIGRpcmVjdGx5IHZp
YSBURFZNQ0FMTHMgaW4gYSBURFgNCj4gZ3Vlc3QgaW5zdGVhZCBvZiB0YWtpbmcgI1ZFIGV4Y2Vw
dGlvbnMgb24gcG9ydCBJL08gaW5zdHJ1Y3Rpb25zLg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvYXJj
aC94ODYva2VybmVsL2Vhcmx5X3ByaW50ay5jIGIvYXJjaC94ODYva2VybmVsL2Vhcmx5X3ByaW50
ay5jDQo+ID4gaW5kZXggY2JhNzUzMDZlNWI2Mi4uMDRkYWRjZDczYjg1NyAxMDA2NDQNCj4gPiAt
LS0gYS9hcmNoL3g4Ni9rZXJuZWwvZWFybHlfcHJpbnRrLmMNCj4gPiArKysgYi9hcmNoL3g4Ni9r
ZXJuZWwvZWFybHlfcHJpbnRrLmMNCj4gWyAuLi4gXQ0KPiA+IEBAIC00MTQsNiArNDI5LDExIEBA
IHN0YXRpYyBpbnQgX19pbml0IHNldHVwX2Vhcmx5X3ByaW50ayhjaGFyICpidWYpDQo+ID4gwqAJ
CQllYXJseV9zZXJpYWxfaW5pdChidWYgKyA0KTsNCj4gPiDCoAkJCWVhcmx5X2NvbnNvbGVfcmVn
aXN0ZXIoJmVhcmx5X3NlcmlhbF9jb25zb2xlLCBrZWVwKTsNCj4gPiDCoAkJfQ0KPiA+ICsJCWlm
ICghc3RybmNtcChidWYsICJ0ZHgiLCAzKSkgew0KPiA+ICsJCQllYXJseV9zZXJpYWxfdGR4X2lu
aXQoKTsNCj4gPiArCQkJZWFybHlfY29uc29sZV9yZWdpc3RlcigmZWFybHlfc2VyaWFsX2NvbnNv
bGUsIGtlZXApOw0KPiA+ICsJCQlicmVhazsNCj4gPiArCQl9DQo+ID4gwqAjaWZkZWYgQ09ORklH
X1BDSQ0KPiA+IMKgCQlpZiAoIXN0cm5jbXAoYnVmLCAicGNpc2VyaWFsIiwgOSkpIHsNCj4gPiDC
oAkJCWJ1ZiArPSA5OyAvKiBLZWVwIGZyb20gbWF0Y2ggdGhlIGFib3ZlICJwY2lzZXJpYWwiICov
DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gU2hvdWxkIHBhcnNlX2Vhcmx5cHJpbnRrKCkg
aW4gYXJjaC94ODYvYm9vdC9lYXJseV9zZXJpYWxfY29uc29sZS5jIGFsc28NCj4gaGFuZGxlICJ0
ZHgiPw0KPiANCj4gSW4gdGhlIGRlY29tcHJlc3NvciwgZXh0cmFjdF9rZXJuZWwoKSBjYWxscyBl
YXJseV90ZHhfZGV0ZWN0KCkgdG8gd2lyZQ0KPiBwaW9fb3BzIHRvIFREVk1DQUxMcyBiZWZvcmUg
Y2FsbGluZyBjb25zb2xlX2luaXQoKSAtPiBwYXJzZV9lYXJseXByaW50aygpLg0KPiBCZWNhdXNl
IHBhcnNlX2Vhcmx5cHJpbnRrKCkgb25seSByZWNvZ25pemVzICJzZXJpYWwiIGFuZCAidHR5UyIs
IGJvb3RpbmcNCj4gd2l0aCBlYXJseXByaW50az10ZHggbGVhdmVzIHBvcnQgPSAwIGFuZCBza2lw
cyBlYXJseV9zZXJpYWxfaW5pdCgpLA0KPiBsb3NpbmcgZWFybHkgc2VyaWFsIGNvbnNvbGUgb3V0
cHV0IGluIHRoZSBib290IHN0dWIgYW5kIGRlY29tcHJlc3Nvcg0KPiBjb21wYXJlZCB0byBlYXJs
eXByaW50az1zZXJpYWwuDQoNClRoaXMgc2hvdWxkbid0IGJlIGFuIGlzc3VlIGluIHByYWN0aWNl
LCBhcyBURCBndWVzdHMgdHlwaWNhbGx5IGJvb3QgdmlhDQp0aGUgRUZJIHN0dWIgd2hpY2ggZG9l
c24ndCBkbyBwYXJzZV9lYXJseXByaW50aygpLg0K
