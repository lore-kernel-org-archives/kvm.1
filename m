Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797407680;
	b=zYpI+BirUr6u6TOehOfLaYcwCv+Kn3+qJzJiS9BROrWm6uY+6mi4rYz+jslknjfokSyK
	 Sh5jTv2uDyHdweAIpINb4W9QLCi7H9AifoZs74pBjWx7Jhmg6zrMB3rl7XeBl4ycL9i/h
	 mK5nAHhV3vDm5VkXYarppc3rRMC2CG+z2bAW7nMmg3yrusuaALFnZYMkGnStB3mY9r91A
	 NZYCEDMkvj55EBIqmNM+7+pspvN5RF49MJ/NQJfJQhezdCUkq269TwQuuxQEOthpt/H7N
	 0xrBjgLOFtptxSX6zvyNG22sUspE69mlIXRokmLafuqcpOIHny1t+CDsIEKEgQUeR5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407680;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=Rf96KuiknD/TQLsm9JZMJvKq9hJUn1wpkngJcKshbgI=;
	b=doS/WgnC/IZojx+/ARjRF5LBFxQUzY4b0yv6EL6oXb/XD2QHyUNfJDO0ejGPBKlKdfFK
	 M6fA4s01Y3uSihSiCbEucMjKGvQvYB8adpaaxwLURWVlnKYUOmDVuM/bv0NhnCtIxoGFw
	 JG3ZJ3EcJDGw+MGi9QyR65JUizkbGNcbAJ9kewK4zce7s2QsZORmqicd1n+a5N9/B5ujr
	 LfDjKHS6+d/LuHiGWF4LlXqoryG3me7uS2kMd20HTNGj84WDUYVZeay+JxHsOqiB57SHw
	 5Q510FIGHFgdl5oxC+h+QWLZzk4mWLMSkUsc9bhwniFgBf/KsvZs598PPoEyAPmCs0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGJyAnIK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBE8606A31D;
	Wed, 16 Dec 2026 07:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGJyAnIK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797407680; x=1828943680;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Rf96KuiknD/TQLsm9JZMJvKq9hJUn1wpkngJcKshbgI=;
  b=NGJyAnIKjpjV84M8N18DVX6Jaa4WATm+JPoaVPnhUQR26ki/tB1bY8tO
   U6/XVfuBc1f+ohoifFM573w1GRV3RPwsCJQcCG9PnPx7/zCKqJ8EZppyr
   S8RIcPsaZ+n23n41aBeBVoLtNUD68TZF0fGYI2Xhnm/B2IsEL53SMSExx
   jhxcG4tHDmVH1jNwJ0HUuZbFrehl13mNawRvpODe3e284Yv2swqUDH3tF
   NhX76TShaRQhpOy7OErxjvL9xr7R+l3BWuT98UQpFcCnxj+NMngQFsw7b
   pAoNLVkcBS4QgE0yTZLyTjL7RTcPhKSJnMSxl+KXB/1VzQGla/y7GiiBF
   g==;
X-CSE-ConnectionGUID: R0dbrcUsT0aumkh7RVIFBA==
X-CSE-MsgGUID: Hl3KOw4RSSWwKh+i9FwQzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6409361"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6409361"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:54:00 -0800
X-CSE-ConnectionGUID: 8BDaOoLPSb6447QXdhhaYA==
X-CSE-MsgGUID: 7Ze3yvADSs2LIokWnFHmPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17331143"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:53:58 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 23:53:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 23:53:57 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.23) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 23:53:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d+3np5ErLmyH/PCDzFuGv02wjnNC06SBhOIRAe2moPkiVi+CaLn1YSVGMV0+pwx5np/ra5bsd+PRpxXkKqgxYWRxJpHbgB3nNGIrt1nazKA/CDeGE9a3SwRzo/mQEExkd4Qed8OGX2Scx0a9pf1apbD0a3HL7Ks1dsNODFPMcB/sz978vmVlTLwIT/En/DndHLorzlDlXegaIKgO6q82XA4CEZj4MifVNoTEjMcBrvNNTDt+bGTdJGQexpg57qcFsVA5ymucK0+EtbDEnYIKT0VzIgijkyTbZsCS2CCb1LbQb3Sibua5vNVbDu9HwzI3pcIOS2GXRsIwB5BgK+Onow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rf96KuiknD/TQLsm9JZMJvKq9hJUn1wpkngJcKshbgI=;
 b=t3lwm+o39acHgDuHi3FEIhX39TBu+3/+oUYnhguK7UNxcVrOOYE+tbsGcgxg7RPl+KWg/vXdlQJv+AYs+Lr3uh8bH+EH5Shhsg1ewJynOht0Za24GeI/fzGNXJi+kQ/WoWH2cVvgsbKlSgtABIJo/u3nP71b0Su1WgS8oki9iFdlWQFGSS1MlFS3iDJTB7Ihug4Oi9+jN7eA4ZlY7KoNgPyh2hob9Lms6hlh4lcCZ/aQJMHpoZwJv3QDaFBIXgT2OglKEdorCIWLI6r1419Muhh6/RvY/Jnn3MSgTOZIAiVJ0t0CNVAQhSjMYmwhd3/qgP8EOa9o9bDJ43i3XSw9MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH8PR11MB6612.namprd11.prod.outlook.com
 (2603:10b6:510:1cf::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 07:53:51 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 07:53:49 +0000
Date: Tue, 15 Dec 2026 23:53:43 -0800
From: Peter Fang <peter.fang@intel.com>
To: Binbin Wu <binbin.wu@linux.intel.com>
CC: Nikolay Borisov <nik.borisov@suse.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>, "Rick
 Edgecombe" <rick.p.edgecombe@intel.com>, Sean Christopherson
	<seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe
	<jgg@nvidia.com>, Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
	<chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Elena Reshetova
	<elena.reshetova@intel.com>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <ayJDh3AP15TeJgMC@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com>
 <axn76QgLsAWX2p8J@intel.com>
 <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com>
 <axprYApj8Efd694S@intel.com>
 <0b35bdf9-b804-4394-847f-a84d09cebd5a@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0b35bdf9-b804-4394-847f-a84d09cebd5a@linux.intel.com>
X-ClientProxiedBy: BY1P220CA0012.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::8) To CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH8PR11MB6612:EE_
X-MS-Office365-Filtering-Correlation-Id: 2997ea66-a0d5-4408-a17b-08df5b49b882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|261009223027099003|10067099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: nTd3yZ6dFlMsOBsA3d4Xmzwcr3WOnfgiOrcFk0riF+XnD4Tf7yT7sJ5LrxqT6PLMawl+mR1HGb7E1Y2qu/ct5dx6CZfSyNeS0PVvJBlJpdGfUXfKPVrvP02QFNcaZSNmypIWtwkaUBqM+eYCynmXCm6dS3A2cjc9N1ulGrxhhKK8xEl1h4u4l395MQ0bsEPG0UuKM9WsHvpE1BYnLofTdxayP2U17ja4kMxazeAE/kWqRP1yEdXQIAs/C4T3BowABxhgcgNmddNqyG4X9bs5Up5Q6comFhqMszd6kYHAhJywBXf9rNT+qcO+3AmbVZuPoXikHJrLC+JD87Syz2zfsNqicjdwIly4+0kbg6yzD43cWPJABoKXaPnzrLoJ1cDvqpnweUqRZq90YRjB2mTt4r2Uf3AC3sebO+v1rYJJUHBZZA6EkgSaEj/yTTjSqvQMqH87ybV31pyETLSsOk1dCtoAIUiLALc0f61SX2JGGo1pwNWplb2ccKZgiBWmgfdVEsSOvqWiVtkjcQD6AFqWxccjwQQ9EVOWJZTXeG2kgcnbEFVtzfhNuPBa+woOxoqX29yLVs/9qK6ajd6NzFCNVDH78aipTGpcox1NfuChjOJYA6a4O7Hpq8SffXxFS6SX
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(261009223027099003)(10067099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hQGDlLTmf0zgZRfl9fdQRghPwK9DfEEUD5Tw8cVkklY/t81BIuaBskc8pyF1?=
 =?us-ascii?Q?wYGbs1mVAjRJ3qU+nonjC2MQvm1ZLBs4Cw9qkyjctu122UYK/WpENJVRj+Ks?=
 =?us-ascii?Q?lc0KxVIYQ9xUCDqObHFkgKFCFY+rtUg+njQe/gu+wMdtSfJiToI6oobYn9y1?=
 =?us-ascii?Q?rhcafQewM6K0ijYTLD7Rh2P02IGlmXvacXLAm3fYjvjNWiH6jXsoK2tyvxCO?=
 =?us-ascii?Q?wgtChQ1xflZ70eZsHkzNyNhJy36AoX+h1A4w7t0of3H1d/eLxeDU5St2sN77?=
 =?us-ascii?Q?ojlqI5GN3rQJZjnUUAG/bGEgZtSOYcmc8Ea5LFkXBuvGBKhb1ybZrkQKCfhb?=
 =?us-ascii?Q?s9G9wwZW/qbNXbUZj7b1FA1ImNIzApV38GiCR6wEoBOZ0Tw0SXjoS4VNNNgQ?=
 =?us-ascii?Q?L1ULRy1n4LEK5hMhXOenIJgUJ3oIWwHKRRSMSmlDX9mpeyR+WLFNHE9NDAHk?=
 =?us-ascii?Q?zFXNAg3lCoNMfjEyMvDtGS8JwhOwy5H5prLpWQZXjCe0myAYsSgOxPpFrn6Q?=
 =?us-ascii?Q?p713/tpmuzgIzW8+FYGA0Sv/brjezALgXDEneWZ1NMB5AFHdr1cMhbZMa4da?=
 =?us-ascii?Q?ZyJn2mcqd9BZrrDUfhfVxS3L5v8qkmNYHqI3VgaczRuftlfv4pJYCagbJ3Z+?=
 =?us-ascii?Q?mwe9deYK6ZZmH6RVoa36UBiLWezq05YScNgz+MWT4AkUEC8fM2Blx84nOBRp?=
 =?us-ascii?Q?YhkC462Z37WfjmFFITQOKAulVbM2/KPkdPemcQq1Kfq9l8Z/L4FVTk5DHLGG?=
 =?us-ascii?Q?uQ4kQBy5FNsyMg9idjDcsOEdO5twH0aXI7Cen9h7Qt6VObnFRfDjqYmn2IXk?=
 =?us-ascii?Q?ZirGVEsl8NZmkqqot2llo0yBGiqUfKijjojtXD9Qc8LOeRoU3WrbmG1aLeBI?=
 =?us-ascii?Q?67zzRUC6d2mFDesWl92Xf912eF96obXSLMM7p3SdLZh/gHQz3y6qzB4jdJnG?=
 =?us-ascii?Q?WuZIZnGEMJmk2D9H4yeeo/KqQNhWkvbIwHh5SJSMl8FxoOCtRRtblwnVfIFO?=
 =?us-ascii?Q?Ms3xhbyU6+B1uZdbVtdSXg8gii5vIgkpsP3s2xsMA3PDi7unsEf6kY8Uhegw?=
 =?us-ascii?Q?0tfm6cTWgbTVdhswz0Oou65hEvW/xI70PyQynTFaIYBMgmo7OmgD2+3JcI1x?=
 =?us-ascii?Q?n+hDw4v+Nz2nFB21H0qSygbWtaZFnW6TDCZEHYDztPHlvtfkmYs3LFByd9QI?=
 =?us-ascii?Q?BO1FTf6fblrTxxiRRiv1qUbWS/MM7VtaUwATOjGytZq5g7gqVjbf2JJCe9oS?=
 =?us-ascii?Q?fienxxTYOzKwSYwxRuxTAwbPFQqggNoKqz7RJM0GOrd92DaUGco9IxN8un0t?=
 =?us-ascii?Q?STUpaNaKnI6hLQhLxsq+HFBdVXj8+/XB7rq7lMC3x4kkpNl/1cWjRx+oCovd?=
 =?us-ascii?Q?F1jN6Klmme/DrO0MHB1WNkOBM2Hf/GEfjOemYv5N8C/r/pae9WtbUAi6BskN?=
 =?us-ascii?Q?oWSOr2fJI3VlZb0KSfSdrKnD4pOrmGgxsVOGuFYumeHvvmMgb+Q1P/fiRceu?=
 =?us-ascii?Q?DykLoci5/elZYYINiRNekNrknuTVSWYZwzahC3MhP9w6iLS6Qtj5r6sCR+ML?=
 =?us-ascii?Q?aWAuf5vRTVFU7tSx0r0WjlK8i5rsN6ve1ak/fYWJsMMdFaet8kbQDXzqh6qR?=
 =?us-ascii?Q?EVXEkBJ0vdskRNKfZuH5K2KU96Brwo+pxbffRMBuQ/mCNDQV4iqh90IG8//w?=
 =?us-ascii?Q?ESWpvZ5RKAn2A56rKQNo4FaZlUf03sQyl1Eo5PZJLAzILOeG4/C8Mms+8KHL?=
 =?us-ascii?Q?TZSiQkKo7Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: X+V9KYvzxd7yCQffSXLZ1Bn5/S6Qeb88WF9cDi1j6+xVCpxrJP3RDA4zTPjW7HzjeXiuAnbXEhKw6p+IhN3nXZPKtCJxKGBmUYH6/NGHPSC93TKKLtklKXzNRkrA3nFt3ZKULZtDPI3ZANoET/2aG1tgotzCfx6lulniFGxZvV9Tic5xDHcWMpzIg9h96mwNJBSq870IPwjegydjwt79VAbnGdw6unwoeCe/hQpTeBmSE1UjghEl5o6g7AHuFa/aw8vJ81cXZu0bScLLXZeEEp2LMifrp3mBMp/aQkw44G8ewEWUX4pJgzLP9Ul+8xAtRWXThEDHtlqeIHZrwJh2OA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2997ea66-a0d5-4408-a17b-08df5b49b882
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:53:49.7621
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +2T7bqvBZsbF1y8W764YFcL2gLAz4sGqkv//pBWZzQqnG0oMb6YAqsqVwLSWStWU0UxWIEL6WDrFIK76YeGc/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6612
X-OriginatorOrg: intel.com

On Wed, Dec 16, 2026 at 11:19:20AM +0800, Binbin Wu wrote:
> > > 
> > > So the 2nd paragraph states that if there are no more linked entries NULL_PA
> > > has to be set. And the 3rd paragraph is what you described. I can see why
> > > having a separate parameter is sufficient but then this makes the spec
> > > somewhat ambiguous. Unfortunately the spec is written in such a way so as to
> > > give leeway for interpretation. I guess not having the NULL_PA is fine,
> > > however I think this aspect must be specifically called out in the
> > > changelog.
> > 
> > Yeah totally agree. I'll add that to my next changelog. And I'll raise
> > this with the TDX module team to improve the language here. Thanks for
> > pointing this out.
> > 
> > BTW I confirmed with the module team and not setting NULL_PA in this
> > case is indeed fine. But this needs to be clear in the spec as well.
> 
> Chao's [PATCH v6 0/9] TDX: P-SEAMLDR: Support large TDX modules and
> sigstructs has been queued by Dave.
> https://lore.kernel.org/kvm/20261210135704.43196-1-chao.gao@intel.com/
> 
> HPA_LINKED_LIST has essentially the same structure as seamldr_tail_pages.
> Could you check if we can consolidate these two cases, and whether doing so
> improves readability or makes it worse?

Thanks for the pointers. Are you suggesting including it in this series
or doing it as a follow-up cleanup? Rick was already opposed to prepping
this struct for migration [1], so I don't think we should add more to
this series. Happy to sketch and discuss some patterns if you want to
brainstorm.

[1] https://lore.kernel.org/all/1a9d23233a1cd68b65c9ab6fb98165ac53a28eb2.camel@intel.com/

> 
