Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041254;
	b=0zndbj9HEVX7/Iw5SlXF4VD5EOwq4K/yJdAA8roOUbajUc0YN/z2/DZ5QBUIbrQbATL+
	 t2i4WnaJMRZV3TzR7dV6I3zZgNTJsXwin78fLFVSj/Vc4kHBX4LPoH929nWPeLzCHisib
	 f/6qDe+f99AJtYntZoGvFSIVZhX4vrxYmBJqlX3UYfvAg4K0BYeJImG6GRaXllnhx7JBk
	 hdHfsXPv7TWtvHzGeuEXpXwgC/SB1Qly546XWnHZcTJ/rB3PbMi5iNwnHZp1dXjHghO7R
	 LqFx9RRe1RpavWl7JH02HS4p3hk78kDyauAfFFnxHYNAFLUVpV+GixIZ/YmtWVGsoLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041254;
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
	bh=YKCua4kT6fePmSbOW7Fb7jqr4e7wiiuhaHI+mvF35AY=;
	b=xTEQZKZUhihsmFVPJCZ51IjuAhCII8PkEzwJuqhEB2vBXDFf3syYvoIEeUogf5I6hUI/
	 ZFzGHHrIfFO+gOe9VQq7aW+QYXrmd0hHHpjLF77BFQ+bhhxHur5VcKtNTQMlPUV5uhxiA
	 GjUSxS7Ria03e8Y01hBwYlte9v4akVlqi8cDTbfKlBZhaZo9qptRcuCgFA6hjpPHuHd0a
	 VmSR7r+LIvYWeZ+QJ7bAOXdOccsnrNPgqRey8L4kxMPpiloQX0is/U1Y/cTb64atd11S+
	 V5uPIoopLXRLGUe3/pErPbSl/yjef5dYXQLOqfvOBavBl3uMSrkTfupiniWHsOrfN7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="l+g/NhKd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838C5606A325;
	Mon, 30 Nov 2026 12:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+g/NhKd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796041254; x=1827577254;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=YKCua4kT6fePmSbOW7Fb7jqr4e7wiiuhaHI+mvF35AY=;
  b=l+g/NhKdvTBmqrBqg+V7Uvp4BXjwUs3TAyRkjCfX9JXGv3Hygh4IYpKF
   EGlKx5o+8dDP9YmJwhzJ4DQ4ZLBRchrVpQvfjsjv5Mwyg8Z+yKZ5JeALT
   V+CAn02J35F4AxwzY9dLrT+H8JaQhqNXKnZ6X5KfuhySp7YhLiKVsJqv7
   RI7VkTheF3DWZnrkAERUmnvPIL2mbZjLOsqb5qeKXCALuIWcGvqV4rXsX
   0uENLYa5skObgYu8iaUo8xk04VLs1AkBbx03+dmOwNg3xgfZQcp+CXeH6
   DQos3kCNEJuqWpQk2TbeTcnjGblnzVWq60dGXK9IxbLZW17oLgtDmTU+D
   g==;
X-CSE-ConnectionGUID: doU9X2x6QKSjnbYR7taO8w==
X-CSE-MsgGUID: BUuGlF5iR02wChCQpzJfDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4865872"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4865872"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:20:24 -0800
X-CSE-ConnectionGUID: s0tq7xt1SjKsaHgzzVx8Nw==
X-CSE-MsgGUID: H855bj0ET3yoLvOCEHsh6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12951412"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:20:23 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:20:23 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 04:20:23 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.32) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:20:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LbvzjiMP+Pf8RN+5aPcqfvYxEc/V7XZmF8KZXpo+K+c5zbfXRIw5srhnK3IV5suMDXX8s/jjj9U3BtPk9m5/ZsWK/4Y/lFQgM09bacxnVESCeXa984PntgZ7MRxvUcTzdapZDVzBgeqt3JZGmxqt1AOG60E+lBqtwZlBy3mrA+tfPVqlmuDKgRR+eQLZzDmxGqZs90vpHqhs14rXlpdGg/n2Et4ucDxO+yEkdDjgJm0qLDoTYou590ja3Yhws7JKnUaa3q821hPKb/5+i0N5KL8no6Jw8lJX343+f8oQN6jYz+b6dhTrvhI/UgZ5vSjNODSuaTe5pQHI2ABOBbVu4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YKCua4kT6fePmSbOW7Fb7jqr4e7wiiuhaHI+mvF35AY=;
 b=Hg90V6pywRArfcmEsEPHDehiSnHGWUJZ65gtABxrGXOJTX6gb0VDDbgC9trFPhtDoN5u+cx4JG0yb9PQEOvYfI2Q6K5GVubI9b6kh9Tsia+gyLGUk4lyGWgAG7TDuZNVpR+jtsqzQjV+/GE9Fl2P3Vfyz2/+u2oeC+mGUJteGSfZDPf4Nl5oPn1D43BNAx/rWww3dRab4aqldllYIuUV5n3sKIFDrNz9zrDitNP3Rf0leaB61kesR1R++p7//QKXIGXUk+ShVAeQlfx3gzO/NfWU7kZniszYuUxo6Zcc2RD8uOsdSsgG5Utt6Ve9bd5S+Uu2ktu5F6a/rmsJrYCN6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by PH8PR11MB8040.namprd11.prod.outlook.com (2603:10b6:510:238::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Mon, 30 Nov
 2026 12:20:20 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:20:20 +0000
Date: Mon, 30 Nov 2026 20:20:08 +0800
From: Chao Gao <chao.gao@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Xu, Yilun" <yilun.xu@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>, "Peng, Chao P"
	<chao.p.peng@intel.com>, "bp@alien8.de" <bp@alien8.de>, "mingo@redhat.com"
	<mingo@redhat.com>, "x86@kernel.org" <x86@kernel.org>, "tglx@kernel.org"
	<tglx@kernel.org>, "Tian, Kevin" <kevin.tian@intel.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "kas@kernel.org" <kas@kernel.org>
Subject: Re: [RFC PATCH 2/7] coco/tdx-host: Establish an SPDM session with
 the device
Message-ID: <aw1p-F3Bn99KUyef@intel.com>
References: <20261116111037.3478844-1-chao.gao@intel.com>
 <20261116111037.3478844-3-chao.gao@intel.com>
 <ac7befe5081a489172d87402e55355852a9e62ac.camel@intel.com>
 <awWKRJQ3_rIgxJVC@intel.com>
 <awqgcMpr9CjMZGdU@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awqgcMpr9CjMZGdU@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SI2PR02CA0002.apcprd02.prod.outlook.com
 (2603:1096:4:194::22) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|PH8PR11MB8040:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b87be3b-9ff6-4492-fe46-08df4edc4cf7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|18002099003|22082099003|261022115727099003|261026121527099003|4143699003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: o6BhM5S4NWqAADIoiQqU/a/NTG53n+yVypgj+ju+FIbwH+C+ceqpc9NR1qj4KRrvLFiJCl0+glETnBXbOkw65xarhw8Sl9jleJjT/vpKYOcO2SdZCl8qE/Wr5r+HuTXK+kWGizetsnCblSOYuUTMZr9r37HkTSdt+CeHv3KKGDubgSqMkypd47xgB0wXowc1QtF7+QQm5rORAf3wm8WjbMPUOhjUsT/ElRoiwqGeu+3JLU6Rwx3xrK1ZzCGhM7t/20AnnjFu6DArJ9IM/2wDpo/YynJGgs7RdZTrihlgvGm6Bi1H9osdaWA92i/5jppLyWbRKNAimAuaIh1mSdNPDv/9Lch1WCaH2thRWYkoQjhKgQ/Rj9ERVfTjfiqElsCTlpV3phskregs1NegIbkRFXHfjcHkYRsnd+uAWYtsYG0hO7nep34otp12SpyAK2SmbsjQ7uRtbc3TYow2w9wA4VwC5kyLiZdGxnMQaqCDbwWGLQWkzsp0VhBsJ3c9y5Gi1R6pRZrf4WVf4gEUHK3ntWRj5Hvp4RB6fd6APHLpkNUkxOCkSjNYhAbVcjUn/OBqIpNswBGU7o3R7GJhMBAz/CjvZVUpS1pEcDjQX/yCJG+0Dpt+Z7Nh18dGd4gNMNoUKfWugr5ShVR23K4CxB++Ui8Hx3aEH0WAMlEHd6D98jg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(261022115727099003)(261026121527099003)(4143699003)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZX0uEkoy2txJREY5dR1E0uPOOHNq5O3VL/lLp9I8/muDf9VzSyrGEmZavQvG?=
 =?us-ascii?Q?jS+YAtwYVPcqKT+E2bk6GJji7R6tUJC3DaBna+VFwYaK8pqC/PZTpCWvCqrv?=
 =?us-ascii?Q?GxfRPOOO4fYXtKSqDXRAlxYdZq6FXHSBDrs4JcjfeUy+9wOnE82938emUyEw?=
 =?us-ascii?Q?N47iRHmKbbl14UyT+imWgkGOwrX1jM/sWVAprMs+Zdy54dhazSfChvXiehC/?=
 =?us-ascii?Q?FWRuZ12h4Eo/rNZ/V02tTvNhcNPPbQGY8QYAzd/PEoi9xYJRdV6JgCXyoAa7?=
 =?us-ascii?Q?d0KYjYIdhpkgGX9R10UsmM0gEcJW6xeMVmmMfqdl33fLP5ol3TeO0fZA00un?=
 =?us-ascii?Q?/Sl4ikr4t1RC53lvnfMnroNrIgTsWZPb7FpHN7tDag7tCLdu3sHxsB13NhLq?=
 =?us-ascii?Q?3bKuLANsKq03anRFBCm1bKSly1VxaMu9hZzDByUq0qaTUVpBK0f5kybv2/ZR?=
 =?us-ascii?Q?aRD0pKKEcu/YWJS+xJ73HeLaAS70u8pKeB4gS4sVPhG1aWdwqQdERzy7jdC4?=
 =?us-ascii?Q?sUGv1Y5TW6Q6JrdudRkeRApsG0PU/pQPqXcybbMFQtn0cshJW4KBZbsFrp7U?=
 =?us-ascii?Q?NTzqX9qehMjCTgL1sBaPqKHg5OzPwNW69S7w0WFa1abnj9WVjUUShX2u1Clx?=
 =?us-ascii?Q?HA/J1zNSRv50n5AR21Br3/jY/78qVSaCPPWj40Dn98MqIGLAIDkq8EiJYaXD?=
 =?us-ascii?Q?QDSjQPsLDLut3oNtVnKQ53MPd9Tff90YcIBgrE37foWEaB65hM8lQkxREP81?=
 =?us-ascii?Q?VnwhfpQfB1Q1uNR3HxOAXk72+ZB251pgxX6yAUP/CkhA5RxAZerXzN1M+F1q?=
 =?us-ascii?Q?i4ONt19sPjC2GomffWoR5c9lArXD07+/q/2+AQEsiMpXbGOsDrdfOwIYipgp?=
 =?us-ascii?Q?AE+ga5lrPFVHVQZkQ/Z6ndB1YSSiAgYj8yxJADjWrmuAjwO53suAf4Hb7i+R?=
 =?us-ascii?Q?yhTlIkvoZi8dJwzcC7pj4cFLhNzv63BzoubH6RnBHT5+sdiSnzFsawWiNVBP?=
 =?us-ascii?Q?Kj3V+uq7Jqk95iajV4wVqvt7h7QpimpYjVAElO7ydBQDKOVn7+O/U4lG8Yl2?=
 =?us-ascii?Q?o8Mrcedznrm1whR3E18vZDQroGFMca/UMvVo+10MlxdtQz4O/VIeCSa+zIey?=
 =?us-ascii?Q?g948FJ8M75P/1cq4mAGugZWaITqYbgwUZKbJRLZ/DbdIsoxW+Qp2OSIVNN8K?=
 =?us-ascii?Q?P4efHvG8gtCbX8Fhn5lw5kh/rmLQvkFzDzH9B+7+NGCo3lhEGHCexEfVF3SQ?=
 =?us-ascii?Q?0dqmNZfK+OrjfG7vq4JudIihGLXaPB0jmpxVCMiqK7UrOFbeJxS5W21jBisi?=
 =?us-ascii?Q?iB7KBkSY3wufoJSeqQGUovYI75L7XAzPeRzHhzCVONDAuIpTXZrZdcCVsy3p?=
 =?us-ascii?Q?Qwu9iI3gwrAnn8tn1aN7aPre1o+60lBNSfdbUS0FZEiPXbxsWP+yZFCvizhi?=
 =?us-ascii?Q?QDqXL3jUBp1KUD3CCCp1TN7jcOF4iFm3AhTC5AniJ806QBcqWoClaXKRPss7?=
 =?us-ascii?Q?mPyrdXUaB+CEAab/PXe+A4Ybn8rgpsPw2RmFAdOk4wth/fbiDvFaAptNROmd?=
 =?us-ascii?Q?8a4+7gAwptwIA4es0schSWELCtbljYPImK6hwjfceZnUtlzhFdEFxACzOah3?=
 =?us-ascii?Q?DTYNi2C8bn21/Qep/vq4XBmCd0CwF/5v0vWBgdsgwhNvvqVv8/0F/d7pnhGM?=
 =?us-ascii?Q?xTz9AEB6ulJ3Apoy80FVh5cltBRnPgELtlb57a38+paTozabyC4H1H/FQwv5?=
 =?us-ascii?Q?+iX4zFLhcA=3D=3D?=
X-Exchange-RoutingPolicyChecked: k9DqUpznXFJd1k+HdRI6N2io7dHn8uAX6NBz39LNBw53lfIHWl1WUN6bupMordadB56mqMBz5t7VF2umg3rh+juhULdhxr8/bzzA0cd/asdq0V4dWBaIDgJNcEFUI4rZMvfY2saonFu0hMXidG2RAzHoGL2a854Tqlz5RxCyBLEA/6oteaVlvDHUBUqx4xaHGSlVfC3tUYR/l/GX9Ptk8g8/lker88pNeU/yN9TQCTQbccW6bDgfRiEEqxxGOMtDpYfm6PjIYvtW2Pkv3OqpDQNeeWotZFMk2F1bbDw6DXtzNUba7FUHTBG5Q6ORM42cXvzn3La0mFvvaE8+WSNFGg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b87be3b-9ff6-4492-fe46-08df4edc4cf7
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:20:20.2450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zVPi1kKXxRISU1Oi/bgzVTelCAOhfl4mIK1yNzpbNkXKJkBZlyhcjz01t752wzwMeV8//9yZASnf3BaY5eAMgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8040
X-OriginatorOrg: intel.com

On Sat, Nov 28, 2026 at 05:35:44PM +0800, Xu Yilun wrote:
>> >> +	spdm_conf->certificate_slot_mask = 0xff;
>> >
>> >Can we not have the magic number? I guess it means any?
>> 
>> Sure, will remove the magic number. 0xff means getting the
>> certificates in all slots (0-7) of the device.
>> 
>> As a heads-up, this code will go away anyway when we switch to the new
>> CTLV attestation framework.
>
>So it seems we don't need any spdm_config_info_t definition for now.
>Should we keep the definition or just to provide a zero page to avoid
>unnecessary explanations here?

The certificate_slot_mask should be 0x1 so that we can get the
certificate in slot 0, right?

If so, I would keep the definition and pass 0x1.
