Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291259;
	b=gRwfNH+qkHiLXcVE0KRUboRK8kCfNlBmY5aNtI9x2hSnme8+M6S8BufXx0f5ZCwcXdLd
	 VyUM4LAKNCqlf9PL39OzR1xhNryQp9h7Nf7m92eUFEX/PXLHNZbfVGFGUQrK/L9Ge1Fr0
	 kVjpUhjxP66ZBnv2iQUt8xe0sytyhiCp43DjH/FA+eUZvY1iXTuNldh8i4S5Mtvi1Oxxw
	 Vwku1q7OrxKOfm8TiNQu6TFcc7P0fUlmQ92c29ccRRwNadWL9LuR1PKwKeROO9Mm7EZ2E
	 r+Fpeo0hU55Gqz2zKU2xKYaLtpdACzZJqvWpJ5zEwTUf8Yn3bGZIQ9QVz/8X24v3sjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291259;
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
	bh=lx1v1SJ3Nd+mYLpepsiZzegA8IMbwomztHDVD3DaeV8=;
	b=MlEex+43YU/r9eDnvf0SrKVyltl+wdewBPxOAmk8K3hcS/0GYplW7Ant4JSUMUgl6fyn
	 4/EOiwmK/LjVcetTW4wJOGxRnC9kqKZEU8IBuxpvNM30SYx7xsyAsIhpDL6GnUm4HGDib
	 rTMLPA7hZOcPKct54Gick4nVyKxFISoMyzZ/8TAogviTMF0ACOQr7ZUxk6zWcMT+MgqIw
	 7pvCfdl2i7QgAq2S75v5MJlFoK3QruPQ5XabQ2mK9FtcNmLE7O01932r4WxAyAgz1TrTH
	 +WlfzgXZcUTaPth7oIO4z35Ci0P+sIkIWOo1epy11Q6Zw3QNnKICQV05dRVhk0DQ61w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZwOgtfi1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA38F606A31D;
	Mon, 14 Dec 2026 23:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA38F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZwOgtfi1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797291259; x=1828827259;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=lx1v1SJ3Nd+mYLpepsiZzegA8IMbwomztHDVD3DaeV8=;
  b=ZwOgtfi1bvBSQbeGqHBpqHdY9u4RUR/gzigKlmHUT32Qb0H8odkXw88A
   TlWpyCxXiGFVcLUwsfrr0z2zrdOJ+fHHJYsRQyMmgX2TBZLQHqnz8uMRN
   jfc3sF/AAV2Wyz+4iK8Fdez1tdG3iQhRzZ+L3h0xOpiLtYox2A6bp538u
   NRtgbQiYYpJoJtbuzCGqfXqNmMsqPI6COuGFu5hOALAzMb2Kff/FkXCQc
   xs+E4tbL4DoD+kl6fOvNYSksbtssnOJcjhx0dEvfKDm35YvAJnhgpjaAV
   9hqi7nl7M5XjHQbnjcFsUdsUxY+wLAihMVBJiuDh3hI/s+C34ZuriO+M0
   Q==;
X-CSE-ConnectionGUID: kog3/JxWTCmzBkay+tLOxQ==
X-CSE-MsgGUID: w8Vj9DQ2RO++zxnTWOtqJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6249129"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6249129"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:34:18 -0800
X-CSE-ConnectionGUID: PQFgDf5OQp+W0ysHoVuhUw==
X-CSE-MsgGUID: ikba2QVOSZiZ2mdVQf+wlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16995628"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:34:18 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:34:17 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 15:34:17 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:34:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wR73BqCg8H0cPJJYW/JPuU37BWMQRIV8DTIWRcKjJAGYzfXSdqy0R6Du6bf0NvLpuuxBIm4XpA8DEacRq8Fd3VqmT0XoTF7PUicCXAG7h1Vgj4qJ2sTFgTp2JVXS6MBlqyheFwUldtQjo2gHHGLtDWqv9/di1xqbWfZmn6XMLRBylVZfa8nEpBcJOFxn1SO+PomIfluHx6U81EoGAO4paLwplThf8jLqPvqN2vmGmJ3PxzJTgantm7f6uor+4HgUvMEf9X0RoM8PnyLzixfAT25Qm3GbCJn/v6elAeANv2Dddp2WDsFgyl3Khw9zraExupUkmHjs/n4qIznIMFiFRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lx1v1SJ3Nd+mYLpepsiZzegA8IMbwomztHDVD3DaeV8=;
 b=NSo401/mhm7Ct14mC7hFI2sDaoWP0sFI8/iaVQ+7yh1aT63bE/bn6UnlVFiEkHiN+ugOltAzjqz2y2/3hhO8KXGEL+3WCUOEl1msxYWaB99Pj5MYdAv997tnxp8h0qeNPgBV+wjv7xwFgnSiuLdXBWna1R9lhTBqrAHTJVysVjogWLtlDkE6PrLp86BmQ9H+B7ClA5OgtnTMBvGoPSgCTs8aI9JBpV50GfV+l58XPhXJc5L5qNo4Gi9REDJnUty50Q+xsDqQWCUUraN7U99rZ1/ft1F2uwBoXQ8M/GXO4M6KUQn1ShetjNXUrRETyLc/T5cuwClXr3h4SfAYgxWoCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by MW5PR11MB5857.namprd11.prod.outlook.com
 (2603:10b6:303:19d::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 23:34:12 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 23:34:12 +0000
Date: Mon, 14 Dec 2026 15:34:09 -0800
From: Peter Fang <peter.fang@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Jason Gunthorpe <jgg@nvidia.com>, Tony Lindgren
	<tony.lindgren@linux.intel.com>, Chao Gao <chao.gao@intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <ayB88djf7jh5hnp8@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
 <axttgROKUMxHzECu@intel.com>
 <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SJ0PR13CA0204.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::29) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|MW5PR11MB5857:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a331a76-7331-4ddc-0411-08df5a3ac251
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|4143699003|11063799006|5023799004|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Com4BQw+v/yhJsNt9moKMrRkIJn1oVoa1nqPJTFHFdc5Godr/SwVs/i1JosVaKqQIArFk0azMJNgkQ8h0cbDTMXWNsjlws5VINqcLSFuWsQVOwozB917RNWkTuPpopT/EeATiYkuL123dUtoYB5yZmduHH1VL7JabJMlFytJYYN074+yZyVmr3VXeRE3kgbFVTkf3mo5BKfmFhxS50JrsC8wugz/dK176mnqpJMgZu0QPsrXVGp2pF1JQ//hkybYOl4ToEx60ff8FFVrqc38kd7IEWrDOSyCkF+eH43KAiwD/6UqIlwVX9I7RBLXlp72KrOch2EJ91DFBzHhUVP7HLu077+LkOC6cJyUs2vLo35ELzoXqHWp6e7IFPvx7kjKqZqfruriS9aoAi85iQUXgLXpxEKdHbZHHjs5pakKIduZdJRkfWIhwjWFNNAOcsv3A81IMlK+LTD1BSmCiEMT+lkVl0MmSpA279QzT+cwifWDlUzQ5JD28SFfR3bvxLF/PUSt3Ef9qpqZFJKmSqudnjszF1/yfmgiTi/JRY/PQR5dV8zDPjJaPORtOGeLLto9Dj+elLXgvcgPJjz1FmP6P136SyZGpwicfqJa9RAVpw1SgspdDduMXPW44X3zK3J/d59XVfy5AeH9ZH93Jn7aEEBh6t/2cFb9fEiZ9Uw9FtA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(5023799004)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WWV5QHoVF49OaNv9NZ0gX2KRq8IpR+HvyRsLwtgPXcum2HZtIFwAr7iXymX4?=
 =?us-ascii?Q?OGSzWcet270GQ3RcFzNw8tGMiq3DbotO0lPa/q2wc+sOOj9nPbdyAzr+9TWM?=
 =?us-ascii?Q?bFre6M5sqIGTMBCjALVQ3jAlOhJe1FpkJukEOR4nJpJvE7CkQyeTBRlARWbf?=
 =?us-ascii?Q?5zrKpaY1bIzbCqwnX/qEYHCJaoyBGJxQSnUYvLI+wmXYADk/IjLAx4XWHO1w?=
 =?us-ascii?Q?cQ1ZOPU/8fUQ8nyCN+RWp26qT36Ow/kNTF6uAEosMKJLFUOWztatvd0ygUAQ?=
 =?us-ascii?Q?3kP/ClXzgnQ3+FQZSMG0ObYUwy9519riWAVqILN99tAERxlzixTtqAl+VqCA?=
 =?us-ascii?Q?SL3MFIsTy1VU5i7HWLTzH6aeG3AzlhQ4xT3/eMnGYOzlbwveVEBJ8UDLCAFT?=
 =?us-ascii?Q?yNr+/tSdVCKP0A354C2LKgE1Kv4lARrpW41yXlMXyAg0iAwnv0kszsRIjpQ0?=
 =?us-ascii?Q?6HnQnxgrM0vSuIzVQomx6N/ycdk4uDxywg6zF/V+b6LxoKsSaJ2kj8VHA7hZ?=
 =?us-ascii?Q?A58TjQFdnJAa8rCcC9I0Bn7NEd9SH9K0Tb1f4Bg8IwhEz4hQ+Lr3v12to7hQ?=
 =?us-ascii?Q?spxkz3jQ0vp8NJ/yfjQr+P95xCEIkmLY0uxt5kP6l7gxnqql+lxcceQunJfD?=
 =?us-ascii?Q?O43BpTGIqZ5F1I7E/v4nAZ5QECK5wZiJoNQmbH28OZ9JnjPslFU0DuqX7+ZI?=
 =?us-ascii?Q?GOjapPQEpZo7vf1AmO4NYnYIWCo6w1NvDP4n5lShyeG+T7YtiQqha5aRzFLL?=
 =?us-ascii?Q?XCLxf6v3l9WPsYr7osFpOcW7qQdO/sLM3Dapn0oIx9iCwxdifmv1pZjjbGyd?=
 =?us-ascii?Q?vTQhaXEx4cpYiqozT/cPHcglOMNNtYrNDcGxpm4YS9noGrJV7kadU3TDpK7f?=
 =?us-ascii?Q?jC6uXcViwPShOHeyX7R9/GYIKfKDta0uHrYTtS6Ut4dKZDZocNeuBh++2gP9?=
 =?us-ascii?Q?x7Yc9Lfc2dCBs8IluahQGZUeR9aPSbJFPtVTylTFS3rx8W08w08CzTLv+Nii?=
 =?us-ascii?Q?PxqeIhjo0Tl81KQumPq+964schGHkqPZ2DXd5deZwR001DkWEBLFhttEsEGP?=
 =?us-ascii?Q?/LAIKqb7TtT75ZPUvlAnMM7xelpYq3I27tGYJnYNZ+OAkzT8dpJda86sXfH5?=
 =?us-ascii?Q?cQ/OspOi14yOYG2ExVeCyCa6Nl2ngpc4FCDpMQ2JyNiTRcYwSqbWrl/BCwU0?=
 =?us-ascii?Q?x5qaIsWfN6NImVLe0d+TwldGAz5CIteLJG9hREJbQqF3Fx+Q9T310AiHLVFZ?=
 =?us-ascii?Q?pwhA05CwjSGLKFOsDcZAo+vRtkfKsYax7SpsafeH7/vAtxiPo8Ocs+lpVXcl?=
 =?us-ascii?Q?sSeEU25xDAj2/3lwUpkX3QAA27lGfnxkeAQF6XRvckwJZLPjnTFWiQNxtlRX?=
 =?us-ascii?Q?aVoUxVLem7M+HloRTSV+30jAw/yHRh9239ltHTUEKnDjJqlKSPDDwxnTVS8h?=
 =?us-ascii?Q?aGa8yTvkFBBMFtHgxipSHyQ/rQSaORT2oHsKd1q0l1BPmOREqyfecYTXBpTx?=
 =?us-ascii?Q?qj4qv8Qpm9p8s/EwdYdwXUO6q8wIP7oGEnSlKyLR+egjW94SEguwCzPRH3Dz?=
 =?us-ascii?Q?lRDTE4KZ0NbalDowMZ3Le876CvosBPig+/vMW9d6RmdnBubT9L4miSFj1fMZ?=
 =?us-ascii?Q?qPQ0ZVHCgPYBCfXyXLEOWYoIw7AL3pTIiteQBn0VVi9TOtXmtx0DDSW94OFa?=
 =?us-ascii?Q?q+DqIHDgBARRpioOl9VeOB6BLsKBPU3mFcJ33ufbL6hdDa1DHDXMgdBuviBV?=
 =?us-ascii?Q?K4kaQ2oDNg=3D=3D?=
X-Exchange-RoutingPolicyChecked: mfNpS/dFT3KX/6RAmRwuL0rbrIPjU5CgSG4j2BC2ed1N/iHJkDE8/ZjYz7hUhrug2JDOFJiGLLfJUwT2wXLbUSHKNOt6WVJrpEX+Ngu4KhccT8wor6wM68kpdWwKsX+YHO9aWVDUnyXQApPC2NmaQwfY5cSsSP/CPMRY5Q+5qpvs6Sl7XHF5W/8THAHLvf7nVfXm5Qa1LCLw3hdR/ZRWs8ISK3rRb8L4oybZY+zVpHS0Z4ABQa3MAmmVg4k4M6kNVts+RmaxO4a76BPHYVfNk98f49V5MetoaRBkev6+17OWVPieMJQsknhTRNyBbgiojGfW/NCb8X+/fijs5bV3Pw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a331a76-7331-4ddc-0411-08df5a3ac251
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:34:12.5835
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Psa54EoqBF+JadZKqAbO/dklGK+DkuK4cROVmgb16ajSvaPA4oT6Q4hqr3M5y0wTNL9I/CxZ5m4HljWGuT3VxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5857
X-OriginatorOrg: intel.com

On Mon, Dec 14, 2026 at 04:04:52PM +0800, Xu Yilun wrote:
> On Thu, Dec 10, 2026 at 07:26:57PM -0800, Peter Fang wrote:
> > On Fri, Dec 11, 2026 at 12:26:07AM +0800, Xu Yilun wrote:
> > > > > 
> > > > > Why does the TDX module expect the host to provide the session_id, and
> > > > > given that the host just picks an arbitrary value and frees it anyway,
> > > > > what's the point of needing/choosing the argument?
> > > > 
> > > > My mental model is that sessions are a global resource in the TDX
> > > > module, and the session ID points to a slot inside the module. We
> > > > actually discussed having the module allocate states internally or
> > > > having the guest provide state pages in the TDG thread [1]. But now we
> > > > are returning to the host-based approach so the kernel does the session
> > > > allocation. In theory you could have more than one session per TD but
> > > > it's not a common case.
> > > 
> > > The changelog says the kernel only allow one Quote request per TD at a
> > > time. So I'm wondering if we really need a dedicate ida to manage the
> > > session_id. Why not leverage some existing TD identifier? kvm_tdx->hkid?
> > 
> > Hmm... That was an effort to protect the uABI so that a greedy TD
> > wouldn't be able to make other TDs wait. For example a userspace VMM
> > could in theory flood the kernel with quoting ioctls (even if there is
> > no guest vCPU asking for a quote). So to me it feels more like an
> > implementation choice. Using kvm_tdx->hkid (or any per-TD identifier) is
> > an interesting idea. I think the tradeoff is that it puts a new
> > restriction in the quoting architecture.
> 
> No, I'm not suggesting any TDX module change right now. I'm just asking
> the possibility of removing the session_id IDA management to reduce LOC,
> e.g.:
> 
> 	/* Explain why use hkid for session_id arg, if feasible */
> 	ret = tdx_quote_generate(&kvm_tdx->td, kvm_tdx->hkid, virt_to_page(report),
> 				 gq.report_size, quote_pages, gq.quote_buf_size,
> 				 &quote_size, &cmd->hw_error);

Oh I see. So how do you propose we map kvm_tdx->hkid to
[0, NUM_SESSIONS - 1]? The module doesn't always provide as many
sessions as the total number of available hkids. There can be more hkids
than the number of CPUs (the oversubscription case).

> 
> > But there is no hard security
> > requirement for a TD to only get one quote at a time (even though it's a
> > common design choice).
> 
> The kernel doesn't have to retain the same flexibility as the module
> provides. If per-TD quoting is what we want and the fw ABI doesn't stop
> us from doing that , we can implement our code that way, is it?

Same question as above.
