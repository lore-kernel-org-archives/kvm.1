Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408514;
	b=yYCdudwMn8MGu23es3xbZkg7x6iK43JeLwDEbJY7A3SEjeB7rdfLPCLjXDBmVjEmQmFJ
	 09p9RcCH3DZkA9/ZLXgM0TbE2IHn5WRaPWPwDRkGq641GusYX8U9ISl3JVXcj826AHOHi
	 WgDF889/wOfJefMuFrZRgZoH6oXOZK3gwHaXb5L+w+1lV4bEzAg118tFGSZ/U2cqwJxMl
	 4Xe4ETwYrY6oF5XpVqUMaK94yj0hRB6IjfGb+hAJcHNpw5ZPDpV4w7higt8KwB5JHq2ia
	 Tbpc7Ugpu1qgXEHpyzWdaF9EQvfpNCHeq1mnwJr/vP4YkxCp8q5Wy8Lwm/Hm6oblxlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=f9vwrpcL6xg76wV3A5E+87r3DfEH5aNQF0F7nkBu6iE=;
	b=o7jCoo/813To0YdGcgoRCNrLkD7EzTFE5+jhxu50FwfWNQClL34SZUGpTAbBT+bddN8v
	 c8SwXxxBpp5ZpjqMP4Ecc1cxZ8GvLCWYXJ0hUipHxuznX2EF3lAUKVOqe/pEx90j7S4Cl
	 eYehqSCwdGV6aLymi1/wdBAMGd27q9cl89wQJNkm5YOorx+g/jHdZw/BhrW4B16Lr7tSC
	 OOBQw2FMYN9chy0n/L7YkNmja1x8uLdeBC6eTajNVkltg8SgqA299oSdWqer9ZyMND1Wt
	 eg5B6r6+123bCjF4FcuwZGxZ+rNs2UWs/CIoee/xfL0bvtNwvyCoIIQrt7vSgiqNRFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuxDIY6E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B85F606A68B;
	Fri,  4 Dec 2026 18:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B85F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuxDIY6E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408515; x=1827944515;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=f9vwrpcL6xg76wV3A5E+87r3DfEH5aNQF0F7nkBu6iE=;
  b=cuxDIY6EmY/x/rEwGBJ69Traewb+GmRhDtFMMc/8yyZ84paHjYyyhaqY
   2Kd6oJMhm5dwHZ28Bjyz53WD3GRIZTdMeynijjPObvHZvu+OSM7+NvQ3E
   y1OkQAOt9kXyBxPkPZ6Qm7X9RZSeh7vzYZgnLO+IMsHWSYk04ryp/Z0wH
   fofd0g46aVsNcMVQgKJLnl0BoBfI4lGc9m9BFeaQIP8QPvBa7gxHafxxD
   pfb1RmAY+fbv0Ao/Awk6Ep9cy6cBQ4ZyJjppto88Xao+V6RfaR/SDPP/T
   ps9s1A7HI2AZGrkT2J4qloSj/bwrJ+orkSs9Tg+eL/MX8EX03TQcsz8O4
   w==;
X-CSE-ConnectionGUID: v7aYl4RRQTqgC/Gu4m7aaw==
X-CSE-MsgGUID: i5EyeUw9Q8O/Ium+UrJjVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5284255"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5284255"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:54 -0800
X-CSE-ConnectionGUID: fwLJ4sy4TA6k45fg3xH/Yg==
X-CSE-MsgGUID: 1yPbT7RQSVaCCerUMgJ9Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13962563"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:53 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:52 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:21:52 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IuyTSvySxRYquhMqKe1U7toq2em/xHopgap4lscKT10BJ99Y4ovNQOffuml4patVQIyzeSiGV2/nKiIP+2llIF0qodPToM3zm0//O0IRMTO0eEiB2+Qb5PbpgOfRBw5UOqq18U7KfF8zKBgTjJs1BdLPphK7u/jRL0er1T+iPw689gQa73wCu2AKfIzJ5BkZcZwb7SgitM7WgtdBd90NptZNsGEU2N4DfLwwVedbtfliO55NbRIuRK040xH/CTdTjlePOJbgZFz7tCkawZ1PFamosYlGadGqEsYYoH0MGHPI+Bqn82hqto+k95y88eHNLfls52FYpNHUrk0wYBC5Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f9vwrpcL6xg76wV3A5E+87r3DfEH5aNQF0F7nkBu6iE=;
 b=ZPwBaq4Koiv2DG8gFmefRkrLSAxvi9K+J8GJ1llYlnJ8NC6xvYKQrdnvCHFDZq6X53jPVE06nspzMoRqOzuGD47gJvSIHK96WxxBWlAmuoF7/RKtzbtp1SE3nSQmv4EKOry3R118IomhDwAcM6GEXpSYQNIYC8HwxKNGFqM7IjfstiRtjI4ABJINHi5PLQqH5JwXCyDW5LwFCWGRbR9e8Ks2xNqqqI9rGnBFy7Aayz3hUmsSuB8j2REyXExTxKYyvyYUHPVUKHifxAK0+uO7Mrxq2isU5ZHFimj37SLtC3DGmQpyuHjQTSpGlwMka88J3DXwk3QM8d4CRcE9WKD38A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by SJ2PR11MB8345.namprd11.prod.outlook.com
 (2603:10b6:a03:53c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:21:49 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:21:49 +0000
From: Peter Fang <peter.fang@intel.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>, <linux-kernel@vger.kernel.org>,
	<linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>, Xu Yilun
	<yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>, Tony Lindgren
	<tony.lindgren@linux.intel.com>, Chao Gao <chao.gao@intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>, Peter Fang
	<peter.fang@intel.com>
Subject: [PATCH v3 5/8] KVM: TDX: Report maximum Quote size in TDX capabilities
Date: Fri,  4 Dec 2026 10:18:26 -0800
Message-ID: <20261204182022.324230-6-peter.fang@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204182022.324230-1-peter.fang@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0236.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::31) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|SJ2PR11MB8345:EE_
X-MS-Office365-Filtering-Correlation-Id: 194eff8a-7120-4891-5396-08df52337628
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: DLaJ/sKor9hCWrPTkTSJO2huSFNBVod3gnCcc6467rjdfDB18DpcBiUA9lk3mlxMU5wPwKiEpe6zvL5qu6yaj66IWGwKjX8qlqdS53rdyE4w+N9RMYn+YQBcCFnamK8chBw2kuzgcjx+dvdT045NDhxsG9gcRLMTXor3dk1ywE8n+9t6GvcMSWIPqpn+LPVHNTPjuoXttQsJ/MHX9JJFR12ru03J2HSBZb/ww+Gf/yyRyDXl+ebhGyDwnNGDXN7MGQQWbTwkldzzLyyccOl735CH+qFZrdNDpUgOS5Khelz3CCd2DBNkBJqrxmuGzFRctZHpcR9NlGXEHb30a5yjCjJ8NolLxtwZAL6vQsR4FuaxAwKqeaoGnaxrjwriOqZtWDsDJMSGXu5Bha8/jvzkXooOImhxlcvggxNZJ4PEPtKQG+hp6FAfCQOo3F1W25Es0Ig6CgnCx6cejVChwl3UnlqXvt/UPfdv5MAow4zmPgq/0ZTh2H7r7rDXPnL2wT7u9pwm2S+C0qNZ5nOICpwL5hOqlYOvfxc72siFobwTQyGd1XOYvvMQTJs674bT6WiTrmKNDAgD5igv0H4n8AfEs6uvzXTPtGP4caVD+98P7ZKpOegSATQa0GFIQgp1h7YijneTxrmJcySVKTD0kPvX55A/t5oZkXUSn32gQzgLuGY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pOCKVkk9m+vcehC2qDkZQdY8jJlveIZHtP0jYpLI8bMITtt6+Iyu25RFMXYu?=
 =?us-ascii?Q?krclLtmr9rv1/0I6D9N73ivQNxZmnFK/kGOmDFyGTEWle9DWbzmsGYWP9YHc?=
 =?us-ascii?Q?+1Uj/m0dxJxzSAJedJ+br/8oJF74igARXXxP7DNx8GHjwT5xF8BxDCLIMZf7?=
 =?us-ascii?Q?HnZk6+YhFQ/uegWpYzODA4huB0qQ2UylHHC5uZk2y49Q75xsme0x6IDcNQvZ?=
 =?us-ascii?Q?hsZO7iCgRR8Go1yPy7t4OwkH0ZSI4KV8dv82d2V95K1bHHzLjGqZJQCewOD4?=
 =?us-ascii?Q?GAzzm0Bpz7jBuqnUy/jg48jeSH0NEFfYMTrFvfgDmqDEFyhpw1vleNKeYXWa?=
 =?us-ascii?Q?r1kTpquYv8WbAr5BrHzGAvSFL4lcwL9VJun4+h2wWkaKpDpL8eDzJ/BvtX+A?=
 =?us-ascii?Q?Rt3G5OnTG1mdn09PapLvqAFkBv3jW3FOwSLu9Z+g//2iBBGteUSTt0VtttW1?=
 =?us-ascii?Q?X9cU+6elaeAydnG6+oXno2H0+bqS0qGbNR2eDtraJIH8IFD+4z/zHjXHrgpH?=
 =?us-ascii?Q?zrXRZIV5q2jcJdALUHIEjthzgERdqdWO5qztKrpNyY3gyp2j8gEL55mom/9+?=
 =?us-ascii?Q?vu/BHfNw7ZlNHGVLZ2PYdlgYt+u2UPfNGyHdxG8UtHu/zIP6hGnaoywfH8Nq?=
 =?us-ascii?Q?RW0fHwMLBASfCY0HugKESUxfowZTTTORn+9TPLpPGM4IjHwsRH9z9V3PKqLU?=
 =?us-ascii?Q?BbA9gdZ2OlvC4Fy+RiGzdZU6CaJcEeI2iruFS+U6SBUO53TGfPeOEj7myz5A?=
 =?us-ascii?Q?v0PuITAFcUG6lEYchxHneAK60Y6nB3dh3wFdt4BxjeCd0hn7leFbyzetcUcG?=
 =?us-ascii?Q?Wfb4LfSEyD4FnN5nP2aCA7vdD5tsvl0oVePk/k/M9v0kBLSQN24su2ksq07/?=
 =?us-ascii?Q?TzrMpeR5vpD1+2F9hIRXIYlHnX9mOH5biuV2PXbfH3SCGuaS9pZPjoJT4z6r?=
 =?us-ascii?Q?Fz5CJaBwEbLmZlQoPKLwG7vZ4waauFu7o0P3x3ubGoS1QyQYcnlEnhkpaQKA?=
 =?us-ascii?Q?cIL0ZBDwENRsJNpkovr/Y85b0hOGQYj3g2oS9aoNnptAzHSIkMp/To7TMrvJ?=
 =?us-ascii?Q?QP2DYTapwB23ZpSRoCHzSm4RS7X9rYxxGpdkmAH9erphoMPJAXM4tdtFMtqb?=
 =?us-ascii?Q?lcxo6og32SrzIm8yjCsSclX3xc3SnBR/xt2NMaah3N2zLAYQuJUufYVcJssk?=
 =?us-ascii?Q?ITAf/GjX691sq+Obvkv6/CRTK+IYYf0iiiVYZoeK+AU33NMQs/YuI4y332cp?=
 =?us-ascii?Q?vnus6BR6T7m/G8cznCipNedwF3l7rQ5Ppo6ryPfgYYRX1aZN1vEpBFom1avt?=
 =?us-ascii?Q?pmsCBctg+TgN1VrQXDWfe505tN47ZdILvClWZWBEGL/zSgLpYRqnSdAOr5CE?=
 =?us-ascii?Q?O8kQm7s6lYYT5efv7QjlGv29qGytf7GNbb0NAqxZNfMtR/kJXsnyth5yQu4W?=
 =?us-ascii?Q?Po+glXDRThyn3199FmoquyRzNVc9DtYHQK+Zt32AYe+FTcP8GNZCUD4t/oRD?=
 =?us-ascii?Q?BJZPJ1zJsuRam9UWGWg0sIelXzN9REI7yAlwjjbk7iR2jH8jRPTnQYJzlKYr?=
 =?us-ascii?Q?G2kK7TgxNm7O9iKmFxCp0N2012Xj9gJQTgnDzwftYAe8qI0B7UtOWj4Q8TZ1?=
 =?us-ascii?Q?GUpYTLNzZQAarsHcibTZBWaK++x7iCBxDvSY60ECwtfq/TAJSdiVIeeX9UKo?=
 =?us-ascii?Q?oUD0OdCq2UY8378ggDCLoRZwryAG+qkEKkxzoZ3BS09y8dokkOv0eibGZyU6?=
 =?us-ascii?Q?kg0sTkZeWQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: dIq0PUMUTu1R9LjgPfSryKSpaGd4Tn5lX3b+4JHx6257Gnuz3hRrSeE93jEBpuRSRnS1rtzvwEMHVnQwgaGICOF8xZCL9cW549gErV4LkaqDjXhh0faB5b9HevJtnieYOMdCEhR3585pEFGOuIeXyjluz9fbO0Hzfo4SyQmIywa4MMpx8VqWjBtsTpdjgMVi1lMSTGG3tVF0ECruXB2zrPI7edX1ZiT6Svu8Ze8daqsuSiplT7wFRc0rgfz6ctF0nytUt4c/Mj9FUECjrTMf3RhmvaDozigmWuZb/ps0EGgTiTYR2lboG04HHROJRc2Jt2gIfq+Lph9bEQ2I8mwElQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 194eff8a-7120-4891-5396-08df52337628
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:21:49.0101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 18xoYur1xhn07wTD71BphfcoXWKLMGlnrHcx5ettoMwrfml6II1t4MdB+THkmpOqwaAIYNaZ7U2+ahDsk6gpJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8345
X-OriginatorOrg: intel.com

Add a "quote_max_size" field to KVM_TDX_CAPABILITIES so userspace knows
how big a Quote buffer should be for KVM_TDX_GET_QUOTE.

Quotes can have different size limits. They depend on the signing
algorithms and platform configuration. A value of 0 means quoting isn't
available in the TDX-Module.

Signed-off-by: Peter Fang <peter.fang@intel.com>
---
v3:
 - New patch.
---
 arch/x86/include/uapi/asm/kvm.h | 4 +++-
 arch/x86/kvm/vmx/tdx.c          | 6 ++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/uapi/asm/kvm.h b/arch/x86/include/uapi/asm/kvm.h
index 9326f48c0d377..ee32d5225985f 100644
--- a/arch/x86/include/uapi/asm/kvm.h
+++ b/arch/x86/include/uapi/asm/kvm.h
@@ -1012,7 +1012,9 @@ struct kvm_tdx_capabilities {
 	__u64 kernel_tdvmcallinfo_1_r12;
 	__u64 user_tdvmcallinfo_1_r12;
 
-	__u64 reserved[250];
+	__u64 quote_max_size;
+
+	__u64 reserved[249];
 
 	/* Configurable CPUID bits for userspace */
 	struct kvm_cpuid2 cpuid;
diff --git a/arch/x86/kvm/vmx/tdx.c b/arch/x86/kvm/vmx/tdx.c
index 704a267e9f8be..5118498a3f351 100644
--- a/arch/x86/kvm/vmx/tdx.c
+++ b/arch/x86/kvm/vmx/tdx.c
@@ -189,6 +189,8 @@ static void td_init_cpuid_entry2(struct kvm_cpuid_entry2 *entry, unsigned char i
 static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
 			     struct kvm_tdx_capabilities *caps)
 {
+	u16 quoting_sessions, quoting_threads;
+	u32 quoting_max_size;
 	int i;
 
 	caps->supported_attrs = tdx_get_supported_attrs(td_conf);
@@ -207,6 +209,10 @@ static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
 	for (i = 0; i < td_conf->num_cpuid_config; i++)
 		td_init_cpuid_entry2(&caps->cpuid.entries[i], i);
 
+	if (tdx_quoting_enabled(&quoting_max_size, &quoting_sessions,
+				&quoting_threads))
+		caps->quote_max_size = quoting_max_size;
+
 	return 0;
 }
 
-- 
2.53.0

