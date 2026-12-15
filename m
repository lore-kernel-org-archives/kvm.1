Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797304066;
	b=gmTEG3iGvjXNzx/NBUz4zcSsH0F3EO9601S+TjuQe2E9L/PfhfX9vSw0CenxwdHNcgx+
	 cLghaskDH4bPVkUnCBhaNbEsNoVKgK/zT8HmDtSaGqhiIlCIG3Dv8zyN89LVq5o1UM5Gr
	 Hyeon7PJEI6OQJYVFDtPyPx3o2fQ1eR7MSblWy4ATgilQtQxnlddoad0qKBUfl8zPToYy
	 50erhztX5RNqSULNjd5GKifvky2NEUksK+JdB9e505QhgM8wYjiCP1KtDxktKB1IKwoa8
	 YveaP6lKIdtVLX3+NyJfPgbBih/4jpTHYj2gaggHcNwb0R6png5VtREus0A5oaGPWWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304066;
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
	bh=LpaWvI/c1Ev9UbW05iuCIEl5DyzMkvps2zoDBcyggds=;
	b=4lEJWvHmUCi7yrYC9xCEDpuLm36ermW1CcBnHGavB58B+ZTl0gdAcuaOi1rJbvZieKrk
	 f30h7Vi5vY8BN2TQizsrx4RLqsndKksvSlJtVjOZSJFT5g4yCGyAt0eIdS7JzkMaGSBGY
	 3N8DPdNdy2YQL4jVuBZW+FBSnDc4hRS+6XYJxs1rmROgtAjyKFcXsf50y2B9HwqPXqK/g
	 QNQPGcOuYIacQabub4ZReIH2zyYHUY/hsZ+my7oojBF9GRDx27B706Lx/6UUDc51HibBO
	 6UDHMJk4qeJrFWVs5yS8ASvt2y8sdbWj+940mm6+ADT2PxU7uw0iZRwB/w4ZsvPqlNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=krocSj7u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636BD606A31D;
	Tue, 15 Dec 2026 03:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=krocSj7u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797304066; x=1828840066;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=LpaWvI/c1Ev9UbW05iuCIEl5DyzMkvps2zoDBcyggds=;
  b=krocSj7u4jpVXBJA+n+EhKPcblkGGrhklo5MXjAlv87pXedEnV56Bb3h
   Xrni0Qk/qSNjaFNxQXbmMQZp8pAwTYpWtnrZQ5VQDZtcsN05d0Jadlzrj
   zl7vvjd0V06P2Vqeb/zJH+cE9PecyWKyjs8lZLMfGUK7R4ACLwuDJuzR1
   mkOy1LHZrG9kEQ/B4DgSZdeHnX4zZVVzkoE0US/hAuPylvzo3mCMY9kv8
   dF5JMZOf9bmM/z60+PaAe50Sa05NZlItT4/Rktqlltjr7oLEr1sFvOiX1
   GS6SSfjm4pgdf3wthItbIbONmK/XoidJfXmz7e2SyhKbIgVWmLvlwk3sY
   g==;
X-CSE-ConnectionGUID: AKW3fFcjSu+xs2l0f8rY7g==
X-CSE-MsgGUID: NLOLqksoTF+mCpKI2ASd1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6223208"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6223208"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:07:40 -0800
X-CSE-ConnectionGUID: J4GMhA60QcW2fBdMpBg62g==
X-CSE-MsgGUID: Jp433LoVQ9SX/oRD+jurNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="18571295"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:07:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:07:38 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:07:38 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.4) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:07:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u0xKUjro8bTCBO6RXppiSDn/6SzyCaE2HxGOrnub5eL4vgzLajK8j/Z/TeeoZKT59e+mPNWg4spddwTI3xWsFCzwus1HMytmYwiEz2Xc3rSHFnFh+NTAdLcdmhqKEImXOmCavgslsc+zI5sGIM8zjzgu3aX/dFwjsZLSxsnK7cJetPjSAV7ycCXVyh8EObUtqyQr8B6ZN7ww1VKEUL+TTwVInhyyELRuFQ860K7ns0npB9bsMizFTh84wW/fGUatyF4peCznoUSQUNdl2mTDFVYYAReJiU7OskJ/UQthg2YpnV+fXjk1xJQTtSMTAY0bkBzvant3Znl4TpVCe3+D1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LpaWvI/c1Ev9UbW05iuCIEl5DyzMkvps2zoDBcyggds=;
 b=Ck/raI7zUVfvN5rRejlHfHJL9xCpHsFuFOVvHqQloprKp6500+mICuLrYc1LhHvnE4B+fjfqb4zbXekD+kif7ZTmzQ90U9xJw6rE1KUa9yVlDbHshtZ10pfg44WoEHdGJl55MrMl7cFixiCL3mZsdE//11inJ97xED8rD4WERfHCVFJK9VQ9n60UCY0LkmzjrWpVENYx5cFAaaf39QptTw8vIfhIuDvrld03/xT+FVpy+9a3PDcyvzdbUO65Sfc7pvI1yQ7StHZWez7HkcRWXDNGQUx6CCD2wOUPC70JdaVTTgF6pEyMBbE4gxxBxKskvjL2sIPZEzl8eST3uXsAuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DS4PR11MB643888.namprd11.prod.outlook.com (2603:10b6:8:53e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 03:07:36 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 03:07:36 +0000
Date: Tue, 15 Dec 2026 11:07:22 +0800
From: Chao Gao <chao.gao@intel.com>
To: Xiaoyao Li <xiaoyao.li@intel.com>
CC: Xu Yilun <yilun.xu@linux.intel.com>, <x86@kernel.org>,
	<linux-coco@lists.linux.dev>, <linux-kernel@vger.kernel.org>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, <dave.hansen@intel.com>,
	<kvm@vger.kernel.org>, <yilun.xu@intel.com>, <sohil.mehta@intel.com>,
	<adrian.hunter@intel.com>, <kishen.maloor@intel.com>,
	<tony.lindgren@linux.intel.com>, <peter.fang@intel.com>,
	<baolu.lu@linux.intel.com>, <zhenzhong.duan@intel.com>,
	<artem.bityutskiy@linux.intel.com>, <nik.borisov@suse.com>
Subject: Re: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Message-ID: <ayCu6u5YJCwVhtlP@intel.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
 <698e7497-e265-4350-8a10-f4b3332a1e01@intel.com>
 <axuITDpLtPEF4qTV@yilunxu-OptiPlex-7050>
 <6e58b379-5edb-40b4-8935-45c885bfa473@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6e58b379-5edb-40b4-8935-45c885bfa473@intel.com>
X-ClientProxiedBy: SI3PR01CA0011.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::6) To IA0PR11MB8380.namprd11.prod.outlook.com
 (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DS4PR11MB643888:EE_
X-MS-Office365-Filtering-Correlation-Id: a60e8011-c558-4362-8ad0-08df5a5891de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006|261021123027099003;
X-Microsoft-Antispam-Message-Info: x7EUZM+w/+gjPhsRyvoyY13ZEg7n8zK3yB1YtBggRb5EqoIRI/McZosigZwQwDWYn5gT2MXuBHSC/8HGYJc0z5BewlPdrFqvzbaB27h3wy/AzgJXfg9atFFuaQbsRt5+fT1IiDmOzX0mmFLJNW/dy5HphhVp5ONF1Pyo7+cmex1Ud9o3g/il4/Zh/R1sKhFgDQAK1cVo0XnLVOlc93O563h3ZVXa+PIC5lTKugmt4Rs9kdZG9V7amZPb4uKgGyuuqyrzrMiTSrGmpvvcE4VhcgrLoqKQ1c0dSyD+7aI5eVPwCMvRmX5rZ+WBacehODfzulUILoCPJeYgCERUhVGAKIWXtT11Xk9/z6c4aVQam7AzR3YLskFHe24WCOFy87a2K4sPb7nGpxQ7GWSzbyW991Grafy6eqXvDNHrqBnPqvAtDunYY9HrAymhUU21tHUIs9MYssdvj7d2+jWP2P+bbZGDQupmE+ZkwjYGw5lEYOMFdyYF8LMp4WlfUJqNZBZ3I7KhZDTXIkA/8diKln/J/gAp0HIOonADEqe1fOSo/qyIipONftdg3MA5R6UXc6Y+3heP1ONNJQEAVKlIt1HI3oDwxfy3nOspmYX9Vfjf9W5RjGoVPIYTOaHLpPwxVItc/sEk7nyJWlaLHL9SZFl0iUmLfaNqpk6rT4TGQ4Q2r38=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5DXruRGblxXPWJqRHxkJDx20n34tCCQDbv6T01s7k716kO0p1AQXoQbayI78?=
 =?us-ascii?Q?iSMAasfMadQaJ8Sds5ERF01OTWvc29odvKXAX3YCI+KDP/dCqAR5Bag69Lc+?=
 =?us-ascii?Q?qz3l+WxuUoyI2hahPfgm6KHjzd3FS2lAm1cWHVDW/GSvtefqwXx7gIRLM5/7?=
 =?us-ascii?Q?c8YZwkOWMF/NfiIyopui8ifSmakGhaikfBMGZ00u4D0XR29A+MOgPR96D0SK?=
 =?us-ascii?Q?vXWBmMJulKM3ZGLFN3A9k0SecN1Qn+xhlE0PEvN2y2HtBGHbdHwfY/+SPBrt?=
 =?us-ascii?Q?wfARlMXLDBSzudy/M8V+GiqGgeChkbmCBSlwPK//+E/Ostlar/Wo7iNEuEVk?=
 =?us-ascii?Q?zWPxh3nV33R19PgMX4YvJlwVtV+o52ihYiYqkXvargGLRVNnaxR10PgSCiOC?=
 =?us-ascii?Q?juGRhjUS3FCmg8RqAcA5bn0ggSIHbX/lgilXdooUoEps7Lf7gEoaUQlrDobV?=
 =?us-ascii?Q?+fzMYkiXDqplR5nYWGYRYyoApDN1NsF0gdaoT8HlhB1LtDKcQDbS1DmOClS4?=
 =?us-ascii?Q?vs75GVRXdRe3oni3bDomKsZ6Vw/W1PKSED+T0gbR86grSHDYSv03ihE3vtKM?=
 =?us-ascii?Q?t7d5/cO+dFwPxlnoclBal6RJtlKXCldBB1wPfiZwDcHVCx8XPTUlaPeXjgd7?=
 =?us-ascii?Q?w4k/tQIpNhyz1B6MT8r2kT8TGry6lgcW1/J7PwOMrX/X2ILptzDAhAo9K9qP?=
 =?us-ascii?Q?R7psy9sv4CFEQEseB9icFC6ILL1qZXpM6Z0mONB2kREIZ6+m/TmJ8K7upFm8?=
 =?us-ascii?Q?mf3oMta/iA6cv9B45kSGvyUnA4EM5P1aLfbXP9B7op+GKvhQzlj/7GGgvdER?=
 =?us-ascii?Q?6i/W60iLue9F78NSVP3Uy7i8aWlrLmF1Rw/xyKSJGvwWgHqUDe8BgKOh5wP2?=
 =?us-ascii?Q?7aF4SrBwsR6RhziEy05b9NzfLbON1rrVZ78L7RnXUM8t0bB6ZbDRyKnsWDI5?=
 =?us-ascii?Q?L8YSFzzi0us2nnIkTMi1SO2G5OVGs0Cu5SWGWZ/mkkXUDbEgzQSGTHg2miYD?=
 =?us-ascii?Q?pJJMH4U4NaWOUoG7woEwkqOeCagGEhG8XDrwboISIBpagGf67IPQ4/B+TzfC?=
 =?us-ascii?Q?2YopoXsrcBaLy5ykEVwJ68P4mbLhVPnJTk6s430UWYJD9fitO8pFu1C5GnXf?=
 =?us-ascii?Q?hv0TJ/32saf5fPZvhh1ejpWwHHUASgYar+yTMQapeCqdHuY5d26NY2KtOK8I?=
 =?us-ascii?Q?o+8hnthA0zhoHoMIST/dfSR/AilKO6VvGzgLY/qYgTqBXpKm8J3jxYAS80ex?=
 =?us-ascii?Q?em+kpzQpL5Dc7RrtfLJuRBkc0uDkYN9AlgyU8TcvMLR1iPAHVBzzfbCRJnE1?=
 =?us-ascii?Q?4iBDSQv0v4PP6I38UsLRR5DWnxYwcER3FO0IJCYZdE0SrCIJfIAhxbATnZ42?=
 =?us-ascii?Q?JmnYW32o0MtkBioHdUI2VueH0hKpGWMa4hNxSLAK77VemJwzkFmmmuhpVmiR?=
 =?us-ascii?Q?yXpBBWL0n/eK+Xx3S29SJBYiL5oKdARyY0W2BuO+Hz6yiLFA/r09GL4LqMHa?=
 =?us-ascii?Q?on1tNVUDBTJVAJGGn5AMpRsK7AyFhvgYO8kEEHrGR1FnjMfb6JNQso5zPbvj?=
 =?us-ascii?Q?FXjmNTALgecbvqJ+vujiTZ+JiglAVk99lygsgzKgo6w+dbPq79rd1fr6M1r5?=
 =?us-ascii?Q?HfnZGunCMhZgGFIjUw/QJCfYHPENUXPeHnaCkMLz99TTTd8PemAJTi57pLxF?=
 =?us-ascii?Q?hHXS7K4SD4rQhOuP/yOThzyIkV16Kpx7VxdAI4LDxVVKdsabj2pQCmbmCbc5?=
 =?us-ascii?Q?XV8TfsNPUg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Eb48C3kUjEMrP6VnzjTkh7dlS3gn6eoIQ68HQX8jnHXDhSavg7n3WICmQAA4Sv3QmijqILnn8NdmY9xudYrxoix5p0hlduPy3IZ7riPVem3wTxR3OQqdEFSbptedgc8LM6sD/kbKk4P88rrZGYU1HI1CM5Vrtioy1tJluuEFtJtvULjl91GGsx/VrGCXiCnqj9sM+Vo4qXpJQ8gQupngwvZL1rIbWyKqLtAMSEdtG0etoPnPRs4ueYhY1Yp3r3X+y6UFE7VPo/FJMFcxh5WTDDmuyIFiNmroQ43oxFjzxhcfyymQWhPSgfGc9cTizBmkrDFHaeDoMokpnf4rabiZ7g==
X-MS-Exchange-CrossTenant-Network-Message-Id: a60e8011-c558-4362-8ad0-08df5a5891de
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:07:36.2595
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EMV3swt6u/gWdck/UeZiyb+PjlTdOpN9Wmd/nbLOqxyXU55UkRu7j67pN9F7vHXkwYqIuX0PNqK9lfoh96MtlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB643888
X-OriginatorOrg: intel.com

On Tue, Dec 15, 2026 at 10:08:51AM +0800, Xiaoyao Li wrote:
>On 12/11/2026 1:21 PM, Xu Yilun wrote:
>> On Thu, Dec 10, 2026 at 06:27:48PM +0800, Xiaoyao Li wrote:
>>> On 12/2/2026 12:43 PM, Xu Yilun wrote:
>>>> A follow-up case comes as the TDX architecture has introduced a new
>>>> variant of TDH.SYS.CONFIG by adding a new leaf version for it.
>>>
>>>> The host
>>>> must select the version to call based on what new features are supported
>>>> by the loaded TDX module.
>>>
>>> I think this statement is incorrect. The leaf version is selected based on what
>>> features the kernel wants to enable not what new features are supported by the
>>> TDX module.
>>
>> This is a heads up for future changes, so I want to be concise here. Let
>> the next patch discuss the details.
>>
>> Maybe the 'must' confuses people? Let me delete it:
>>
>>   The host selects the version to call based on what new features are
>>   supported by the loaded TDX module.
>
>If you want to be concise. I think it needs to be something like:
>
>  The host selects the version to call based on the new features it wants
>  to enable and whether they are supported by the loaded TDX module.

How about:

  Selecting the version will add another branch, like the DPAMT one.

How the kernel decides which version to use doesn't matter in _this_
patch. What matters is that there will be a new branch, which hurts
readability if it is also open-coded.

Even just dropping "The host must ..." looks fine to me.
