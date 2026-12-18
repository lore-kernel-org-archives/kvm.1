Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582158;
	b=SrpPHuoMrS3xXjeDfoSqrJekH6Zi2FlnxuU5JTWBhmacsxpQM/PF6VM0n0vFpSSS0NHV
	 owK3NndOHJ8d6BUnJOF+8qkv8U3NwFvghe953igJ0ITZbtgebWfMeDRawgKGXcU/Dov1V
	 Nv9zS1KD/Z2OEk4iu0zWl7vDXNGL9nCG6EvE6PvH5lLqEAaNe5aiTvIvQaKt0aknhfDbc
	 wxwN+2olpdVbau7thAn7XrmDNOm0WkUJ67MTxKDpmleEQBG3zKqBBa882EmJclpPeabEV
	 CPFmr4DUgBt8LwijLriyy0JP7eScE9vQVPrPaenKlisL2X13nY+DiByhiMwiF71cqqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=bzuA/1ElUahAP54xy05q4zHlFmrgKpOJJjlz6Rg9JtI=;
	b=d3ogM5W1fVFmOvMdxs32WY+ZlVqdZqiSM/mW+Ez5mVptooNtY2oiWAPuWH/ylbP16hdE
	 aAMoCKOj7FeNMZwoSkpDQ/OhWQPH3ALpDtL1w3O+GyatKwnV1bqb4GEkb+I/l/oZG7amP
	 p+w8p/r7faS/dM8++doP9ZujQfYFYqnpLSdrlie/Xcsvc9A50WAyOp6Jk9S6StuX8QaiG
	 jsPaerxFaITEup5bpG8OZllF80y29rbw8LALd4D68eU9UCxq2z98RCtQqPZOjQpxMZzyM
	 V0y8pCrSwfZykDdIbvOCI91YRZmTj9fWTQAZji8uXtfBf6y9kUydCVDQcD/kGZNJbdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dHaOXBmX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F841606A32D;
	Fri, 18 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F841606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dHaOXBmX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797582159; x=1829118159;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=bzuA/1ElUahAP54xy05q4zHlFmrgKpOJJjlz6Rg9JtI=;
  b=dHaOXBmXBO2c89OhuGPl/DRzyHuUWn5XtFkhQTxqWhgL0hVPSbmdd6Hc
   SjKJFFHUCAefR2i7YKY+TxNrRVS+5/5QeM7BgQKDH+0v9zeUX9qHuTjFI
   GB/jhWki0SVVdJyTL/m+hKxsjUL3g4VrH06ase3pFkERBkFPpSVeOViqK
   JC7czGh0dqoa4CkH9PyNXjReNRXvS9KA1QxKhTe0IsWl8V//xjszD229r
   D/Y6Pe6grX0x8hrWpCa5Jt4Zgn1jvmouQa37RXiqu+n9dkGL1e3/L/Ev7
   zhfQWnhgIlQd7DWHZEm5ig0x440yxON00WW/Ipf6qLzUy5qx8Mu0Vaeg0
   A==;
X-CSE-ConnectionGUID: rpjLBtidRIOf98CUNLHqcw==
X-CSE-MsgGUID: Xr5At68BQFOTr6BCH5juVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6652172"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6652172"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:22:27 -0800
X-CSE-ConnectionGUID: Vs4YEhHtQsqxZsNtJFJSyw==
X-CSE-MsgGUID: g2+xy2OORRG8PW7h2Dz4fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19635730"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:22:25 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:22:23 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:22:23 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.53) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:22:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ytlvf2tHYTsU+dxrEeHcxPDg8h66nWPVsmQsshi5jcg3ymirwV+rPINppiJkbikREd9pm4/Phij5yQuokag9snoSPqsnZOsWCE4aWiuHvGYqsRdXv/n8BiPyA8ZRRNgUz8+ZMuQ1qNO0BN8r2s1jYSwuRmhNhdBNTDDG1bnhyrjdmJeewiVyF/6toBRuEyFg+BPhn5E4RmaPLJGs7prr15cXJExYLrcec72+Uphba2bfjbkT7sv0LbwRa0aDomcILdXSpbVYQWGmQFZDDVzIMslkF0hXpKIXFf4EOAKdSvEdfDVZCQYDt7LHqXENJXBREfxTy0R2qvMuQGp+q+VEhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bzuA/1ElUahAP54xy05q4zHlFmrgKpOJJjlz6Rg9JtI=;
 b=TBY4cVYEqgSEYNXw7eLdyqacG0uEpBRm3aH0Qnq+RN1Sr2UdCLLvFiEBz3uPdnkkt4I43/dSltM8HZL/73pVn5lFdc7UJJb9u3HpBoRVDkxNJZ7Gf9kZzSfGM6eQUP1hEaluwQ2GQkJccH5PZz1fwKF7KbNKw5XN7XJnPf3SF6Do8bg2/3xjCumqZIL0OTg6aRaauoYusyFALuwyWkRhR+kjV02cTe4IcUR6CNphulkXWJI5EWc+TABZpS/gtmpBNupkV0djQEdJDIzhTsqvjXxhdXDEpo1+U+xx2CT54kpfDZUTQwOiWU/kzvAWUeg1FksZvL/HzNQt0nw5nTw/ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by LV1PR11MB8818.namprd11.prod.outlook.com (2603:10b6:408:2b5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 08:22:15 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:22:12 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>, "Hansen, Dave"
	<dave.hansen@intel.com>
CC: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>, "Hunter, Adrian"
	<adrian.hunter@intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "kas@kernel.org" <kas@kernel.org>, "Xu,
 Yilun" <yilun.xu@intel.com>, "artem.bityutskiy@linux.intel.com"
	<artem.bityutskiy@linux.intel.com>, "nik.borisov@suse.com"
	<nik.borisov@suse.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "Duan,
 Zhenzhong" <zhenzhong.duan@intel.com>, "Gao, Chao" <chao.gao@intel.com>,
	"Fang, Peter" <peter.fang@intel.com>, "Maloor, Kishen"
	<kishen.maloor@intel.com>
Subject: RE: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature when
 DPAMT is on
Thread-Topic: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Thread-Index: AQHdghlrLsmOhGSCekKQ8Djn2BvUVrdggcqAgACQigCAAEuvgIABII2AgAAOU3A=
Date: Fri, 18 Dec 2026 08:22:12 +0000
Message-ID: <CO1PR11MB4835384A9A76DED2E7C05BB88C5C2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <c9b9bb654c2f72cafa27cf539b7ba99c929652f2.camel@intel.com>
 <ayOvFD6WGHvsjFMH@yilunxu-OptiPlex-7050>
 <44e37a60-3bee-4411-a097-3baf60e81ed7@intel.com>
 <ayTgn9RSsZr70OHT@yilunxu-OptiPlex-7050>
In-Reply-To: <ayTgn9RSsZr70OHT@yilunxu-OptiPlex-7050>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|LV1PR11MB8818:EE_
x-ms-office365-filtering-correlation-id: 04efbd27-36c5-4c7b-ec55-08df5ce0041c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|7416014|18002099003|22082099003|38070700021|10067099003|261026121527099003|261102123227099003|261022075727099003|261021121427099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: HgqoeRCug49rr1vXg+yqNO+NUJuD9n6Vg4V2jr9IIs+QjlE7OyBIDSjZUvH1mVl+9JriUPm5Tp8p09Is81Q2nAUvf3rKwMy82F2nKKzvsOnl9WPRj/wyaEnWdbhGm26mBbQjOv9tD/qE2GMbIzumtlYVG4WOYjlpZuEnx3CHoJ4q0W92tch7nKfgLc2fA/p8/n7uKQyyrQ1fhe3tSbg8CDfw5jbDGNT/WW0ooeVkM3HTE+2KBWyY5r1rImKAzpEy4vplrwqtM3QJX3+MZiNLvTTWMPWrvSMt1pkm9vsA612F2Uv42S1h1IIw6N89cGACo1lDIMszLxPwCoQNV3ErMNL3+BICGxfb9b4tdkncWpvZDHuYtplJBfI4C1pUdVNikcTLqolcuhEq846YMUeRx+YI0riBfPgTMGSZkdW+tOV2flevyfAu6FLW5dHBLc91oGciKNBzuAtsw7L4ZozjHjcla16FuS/It8gFXvaiUMQsRvG0USr4k3xqd/nBYECRjX2WAwJxvhBP8lzKRYrhmNmKDLJeEdK5sXhk8j1kcIVqsI52Dwwg8Dt7ul3eZsJePjJljhbZFh6z70gCxNMYL9jRicVqfT/Of1ZPDwg8RgC5yVaNCkqKrnKeE2OvKDN8Vvawe7doWlBl8rcX7c9zLqdq2Ucu9Dk5dC+wrcxMaWWT+7Hp7O3v1MdTQiLZwiIgp8hI/SkbSYexInp2zOLwddhQy6nEjQTsYkF2ZrYfep8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?J9A8eKpaEM+jHHg0Ql2D57F7/fq4nCJ9hAPGLqLavx6eAapeTaPHxJ0qUMio?=
 =?us-ascii?Q?0YxQT6KbYlTo4tPkn4E5UGprII3laQSxPytzrlEuJm3LstxQjV+yL3p1HhGg?=
 =?us-ascii?Q?hT3SjKtMg5l4ZbN7kyZhccIi7GeEvP6EgFLZA1yKiVbI8oB5L0xd6SfBIqJg?=
 =?us-ascii?Q?c6/7UmwroPdsPwsJor39dIgWaa9gtZBNzkpnuc/P7K2WHrTAKXgJzH+cH3zP?=
 =?us-ascii?Q?WLQK4xyUWOgLHcluVqRRBGZ4QVLSBN0i1kBr8SKU9LThkERO9FJ8VTGII8ME?=
 =?us-ascii?Q?hQnGsGLtw+SzOwKPSpbjAZRwxNW3gb+QnrKH7HGRDE92FXfG93WNrW9+PqI8?=
 =?us-ascii?Q?IX/QkSNlT7RnLdJCLwm9slS6clV5d41WdPyoaW0W4j9qaCLkl1ix+/4Azjl7?=
 =?us-ascii?Q?SM4MbFhi+XoO9ggEsoBHgNmhQ+MNmLmQi04lNCJlIhucFKS1W7FU+pEArHZd?=
 =?us-ascii?Q?wndnXIdbuxOSITfHr5oIKBFSiUM63QJ+IZs3Qlr2TdBfUaBlSL3kkz1dX7um?=
 =?us-ascii?Q?1S8CmYZk3uBBUFTMN6nwxyZcf13oL35fkT3aepktgH32NQJ4CZM0BFr0gT9N?=
 =?us-ascii?Q?5bmz4nYgm8ZaGmuokhu2dRZpbpG1UwsQ0IezGTTeQoCFbK/BVrfMfxLPfUd8?=
 =?us-ascii?Q?VY/0Ll6ogsSSU14Vl2V0x7mozgLffp3htFEx/HmLlCLaZDA4zLpGV/cIa9tO?=
 =?us-ascii?Q?tJelhfeQHIUdfUdCZbXUY6OxJmPgK/ben0nUdJScdr3gTYZ96QsimwIMYVYa?=
 =?us-ascii?Q?EmwuKKeAGAH5WYN/1lUErqEO/YPl7NB0PZ0GXQBTrhldG3c2OPx35DvOOxXZ?=
 =?us-ascii?Q?kfaKjwbFCuVWgx7GG9igEtCt3cKozcBGaMD6gB+iEzAvm3Zr0hl5KpgthS8M?=
 =?us-ascii?Q?gqBv4UJOIwghevvau3+L8H4LlPkqLhJCHmU218BLA3RtRs1Tf88TF7yy6wAZ?=
 =?us-ascii?Q?lZsF2RLTaB9PX+6TzXmFLw7l4iM94aGG8+/NT+hMwcj2Ql7+yYZliz55soQ1?=
 =?us-ascii?Q?+iRcv5hA+NqQZYGq8v/9pr2ivqbLV6j8MtouREJPbTHHEGJbQEvGDYmFQLch?=
 =?us-ascii?Q?smpHx/qunxmBuR2zpFIHAoZZeLImlmO/h5PpT6wp+Koqejnz64WLioht8J8j?=
 =?us-ascii?Q?3ekYCGsLx52CAVl8/5q7tzuPC5rQn6Iw/st7soIcs+3HSuNA8Un7umCQAYoM?=
 =?us-ascii?Q?ux06pyjlsxY14M1WSJKQB/Gtaq68otzj1/eDnkU4nHuC+mH2ISrJ33/UWOrb?=
 =?us-ascii?Q?VS6obDtneNY9Yxt08843Xm/0h/XaZZL1eKKrr2WNVhagL+MxKe4OthdnEtoE?=
 =?us-ascii?Q?A5b0+8l1u5+Wyl4cMBST/vYlHZSVt3O2T6jOwSxYZUWG9FfjwDv4s6hRTVTQ?=
 =?us-ascii?Q?NNXza/84GVE2ls7IB+RllcfjdHhnK95pz1hGFJoZCPLB/52lfaCQ4ct8hZwW?=
 =?us-ascii?Q?zv1tIlMr6uRtxjtfTtN9vWS/4rpSWok7+PvRWFfubjrGlieS+Dg1SyVXrHgR?=
 =?us-ascii?Q?K01WCyxx8nT/0faAw/8696xjJgLIha2e/1CgvIzFbYcJILJTgN1bg37nnhx7?=
 =?us-ascii?Q?NTBWicG7jiTqTLgt2FNe8s8Ku4IoORDbxtjfHz9HMXyWXKigseDiQESBuai9?=
 =?us-ascii?Q?lAiLk1zaMuNI6d6wQbPK1M4/TMBkJ5KKvAl0GFtaSXmS+eDJ7sbgEmeHJaFS?=
 =?us-ascii?Q?lRmfXwHqh5+oxf8dJhugM/NsuiKStrBXkPQGIflu1YgURtufhj8O8+dNmb+F?=
 =?us-ascii?Q?a9AKRUGl/g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dZtrRuI97zr/isEoUSCjHRg6UC/f+YJnl7xsFWBpquB7tG4u7baVp82Vtajev9XvjjjMqvCl3aE5U/fgxCNvB+wteDYJDzftEG6kOM6mSZFEfTmSJ2DigBUWYqGFzFjs9Ehg9RINgudZbn6mfjL4CPjVOajae9Y+/CV0oGZHzyfp0oLxykD0ZzBGPZgT9mPL5RC7igJ1SFjzy39Q+fccVNBiqvyqWwhXJsHqjnNP9vRs9eLnniyvwhZidc3XysU1OwCYBYge5Gv90K/Y07cpuSv5A5yJC2op/1KQjPbmu/HOoY3b3D+99un1h7TQwR01ky5HhKUQ9pNP8koCeR6/Fg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04efbd27-36c5-4c7b-ec55-08df5ce0041c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:22:12.0737
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DXR4egju6riO/DT4+aSMpqeD3+s7CFU+ebPcKvyyC9TciAOJBo0GvJyenbXtE+ixmQ3U/M2AHeAIdsebtHpUsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8818
X-OriginatorOrg: intel.com

> From: Xu Yilun <yilun.xu@linux.intel.com>
> Sent: Friday, December 18, 2026 3:29 PM
>=20
> OK, how about I add an Documentation patch in the end:
>=20
> ----8<----
> -Dynamic PAMT is an add-on feature that allows a VMM to dynamically
> +Dynamic PAMT is an optional feature that allows a VMM to dynamically
>  allocate the part of the PAMT which tracks 4KB pages. This reduces the
> -amount of memory that TDX consumes while TDs are not in use.
> +amount of memory that TDX consumes while TDs or some add-on features
> are
> +not in use.

what is the difference between 'optional' and 'add-on'?

Can we say "TDX module extension features" to represent what add-on
features imply in this series, then "Dynamic PAMT is a feature that allows.=
.."?


