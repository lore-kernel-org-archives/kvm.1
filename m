Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384931;
	b=sCG3TzfIUo7CPVzL3rGd1yfyusYYit7QMJJE5Fx/xX83+vi+RHelU+EwfDNSjU61jMSa
	 kwhSYw4xuwIKSNNEuqsILe9QCmrdTqthkwdyNNhzx5jvfJ3Kt9CclcDeOHvpukJB586BT
	 fBW8Nu6zENwD94UWCNK8KJJP//t5XjKkOFGQPy9HZSQNBJtXCfDK29/QqQvko2jpTm6jt
	 n6PYSRX8lVPwfnH8OPHFkNWOqVz1I9XPjfeAp8zGCJMo07YdKI8jzZQtIFaPik3m86CPQ
	 JfSyYPphDguBlB+aRnlSGAiE9AY8Ips9i6J8IaTJroalzUg3uO0iob3bFTdU1sP2Orw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384931;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=brepwXDTTw7uGDFJPgDi14GEWMNP6mE3Ty6G5+BFXvA=;
	b=vI34qshaYwJp8gKd8clzXX0YNhDNadS58F+J8PrzkOlxONi0EislLdmSLE91nndKSKjg
	 VsMdYQ0WB8OgLZtATopSY6aDpKx9FqKaAzF4DK+a2bzkEHpVLIJmip/kQnTvCQI9U+uZU
	 n3jNqwMgFvZaOxjc1Hzqef9PkPR6/bQnq10/TcbgUNGfgqpeK19E8FSQfdI9PN141FXVz
	 np6oBUS7LXt0HEpjmQDNiOdHy8ir52vzseBTYn637viHk5DYMHqHhxzivFoQaoxerDIiI
	 h/Dm5oDsC0nH3L4Lg9mDyivieZ9lrTlw6fGOB3z/6LSXrE7UYTXInzUSf1B5YVpo5Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C5Kn8y4E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D59606A332;
	Fri,  4 Dec 2026 11:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D59606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C5Kn8y4E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384931; x=1827920931;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=brepwXDTTw7uGDFJPgDi14GEWMNP6mE3Ty6G5+BFXvA=;
  b=C5Kn8y4EZtjUFAXfu2ag695mqzEVtysXrUfi6eSimNEl0FqIqmDqYovT
   VZ7AlHx6b0XC9dRadTZORe0geGNQRu1Sewu/+nJZVW2WaxPcr/yELUcUr
   1+54V/7b4AVAGz7crrpd3pcLwU8w48YoqnnaM5yF3zFGF5lQGHRvCD2Y3
   OiH4BqhU9OSnVWk5dTGHAwY+IYZgMdlazIwdbQSRiOuSg3FyD2yPSFwyT
   z36gSfboXSwokLRWiVpW5Rbp6VXYtmJOpKAquPyztUjDgaL/rp20XA7dk
   7gGGN/CG4G1Hkp0vDgwimt5bpkfAhJHLRAjHcJIkF/6eQuQ3hId6mkHzX
   A==;
X-CSE-ConnectionGUID: Qulw5XLiTVma5aaSnU0JOw==
X-CSE-MsgGUID: dIuKXZYHStigrbhoIl+vFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5278981"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5278981"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:48:50 -0800
X-CSE-ConnectionGUID: /MHCPTIBTcWvj3UWK+4PBA==
X-CSE-MsgGUID: a9F+X9WjTv2kiqXLSAgUBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14316571"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:48:50 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 03:48:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 03:48:48 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.53) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 03:48:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cIaMGTkvhIDm9W4nh1H5I+8cHQRlM9XebFU6WWKj3KCH042wFz1mDC+VhwxxfNG0pfaCYUHZnVuWmCrh9pZalpiTaBbTEbrBbr4gYp3ExExFXGiYrIy48SUuinj9ayrc5hIPh9VEMGrfBDWYzb9zW4jLVD+9lGhLSmsiEIXuRnbB/KFs0kEO0/GF9ATZaYzbNO5d5sCr+glsDJ40Xwfs7P7JMJBthH73nDGH0y5lVxAnRQeDLmg2756KRDngnYfXwwvD7VGANysFRZav9o8qERu9ihyM0kz62LhB8aeOMaS+fgRODRi9QqfgqBB/tzyK+G4XCHxxGsB5YxOO9liO7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=brepwXDTTw7uGDFJPgDi14GEWMNP6mE3Ty6G5+BFXvA=;
 b=G7cwCViDKKnNsTZPfXZYdOfnp3k2k//6CWoWKgzJQdUA5+yneEkEEBW/yHVnLO/DRn2dKxw33JodlXMffvGAJ1m/e1aass5iyyDOVb+gwsTZsIYTpcg2QNzTztRq2rEXZOzZV0nK2XmGqc0GkkqgCdB9xxZHqR7259+Nl0zgAT2KcijOqclUkycTtVoIffVnN6NcikOCz5ME3W9Qwq8StV4FdLAqd3xd4h7+B8MpcH+C4Kfs/pBmrjeM/W1RTU8eaG2Utt3n/OGbjMEQDEuWCF+y+IevRcPmmtpnWye6si2FwszmmhH2jk/ewPtQxj+/FYGIaCFr9N8mqnT654mgOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DM3PPF818092190.namprd11.prod.outlook.com (2603:10b6:f:fc00::f34) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:48:45 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 11:48:44 +0000
Date: Fri, 4 Dec 2026 19:48:31 +0800
From: Chao Gao <chao.gao@intel.com>
To: Sohil Mehta <sohil.mehta@intel.com>
CC: <sashiko-reviews@lists.linux.dev>, <kvm@vger.kernel.org>, Paolo Bonzini
	<pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan
	<skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Peter Zijlstra <peterz@infradead.org>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Tom Lendacky <thomas.lendacky@amd.com>, "Nikunj
 A Dadhania" <nikunj@amd.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>,
	"David Woodhouse" <dwmw@amazon.co.uk>, Binbin Wu <binbin.wu@linux.intel.com>,
	"Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Yosry Ahmed <yosry@kernel.org>, David Matlack
	<dmatlack@google.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 3/4] KVM: VMX: Re-inject an ICEBP #DB as a privileged
 software exception
Message-ID: <axKoj_4-YB2OhuHC@intel.com>
References: <20261202080224.4165883-1-sohil.mehta@intel.com>
 <20261202080224.4165883-4-sohil.mehta@intel.com>
 <sashiko-outbox-245215@kernel.org>
 <6294e225-2479-4bfc-b4d5-60d290f74009@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6294e225-2479-4bfc-b4d5-60d290f74009@intel.com>
X-ClientProxiedBy: SG2P153CA0011.APCP153.PROD.OUTLOOK.COM (2603:1096::21) To
 IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DM3PPF818092190:EE_
X-MS-Office365-Filtering-Correlation-Id: 842d11fe-4be6-4a16-49d2-08df51fc8ce0
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|261021123027099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|56012099006|11063799006|4143699003|10067099003|261009223027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: tUQIeIV0CYPGGQ01nPSv0G7jK5U4hiH5epuZ9PiRLKV4s/cmKlV+BddlX0ObwS4Qb/yNahFwy7BBSi7tSzxL99cUqOj4Ce9kW5neTq/nOmJyxZhyrhssL1aLQ/GLwmZpha4mAwtWXSj4EP/+Mxn27HnIsZNonqPpPWMwhp426NlT66yfxqSRRGRagGUmlvTjCMysmmdNZfDDZX7O8N29nV2sEtYIGr1dR2T7SwMgHd0e0KWeIGaegCWzFgxuHPw+iD7PUiGgqZ3X+EbPkbX1T9CdYiJmebYuyJR7wzpSo4XYNHLbKvGCYnAsyPIgPSSsk2E6x0Na/bvO4anl20eMgvujKEWTg0Yznw0H80FpPf55kSaaxGluEtI+Q34mJkaqwuBbcid5zi2upV9GdSZCc/76qObgyl9zEtnUzhm7LPPiOkyGwjZPAHnQPTSpfP3cLa/2QmZ249mvfUzVnqfAXxutgquNhojYsrb2s1cN0Jf8+ZNW/W+jKimwyxMT/NaCa8lMYTIfK6CXed5vnvxcCI1fr8B/X1Zgas8bbI4n/JiCLE+hgZvpMErFnVeHZGYUOAHh+ccHJ5s9K68CqsMrQhrfd2mYGuwaWMR+cDyjelflUbvsFN28clbknpATmo2vDnfdLV5owLqKM/gRVRcRnM1VQ1pynXMKgbSqFKSwV48=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261021123027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(4143699003)(10067099003)(261009223027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5GZw7u2rizVzi5uIFU7Kbi7N5HNjV+UvQXvy7q8hUxDr50SbMzXOy6v1H6az?=
 =?us-ascii?Q?J/18v8N4mW+cO1haN4Yjm38hpVS4GsiY84imeFfazjrBnYkspdwg/C36vpBU?=
 =?us-ascii?Q?DlBY0ykZw1wLA7iAl3pHSB9qwprazjqrFzN94RPojSWqAaAtzMMh/HqLtg58?=
 =?us-ascii?Q?636hXznLdiVrrOynQ1SLCmF0urzQiNTNYFTQlepCTaSVweeTzfNvfRUSQAY5?=
 =?us-ascii?Q?Sg9MwfUd5hFbtKWKzxnB8OKpbMKNhe0UgjyyFo98i5GZlIS1y5p6Buvc2TqN?=
 =?us-ascii?Q?bzvG+A2N5mQmWcZcgTjr8BCDmGn07Hk4fooZRFpIWiyGoiuQBl1/9k0nzoh6?=
 =?us-ascii?Q?FJYFzrkGqkRFFPP6MkkhXExZosjIUBq6euZXFzBT2PpGWIfvefPGcUBIeGK8?=
 =?us-ascii?Q?i/d/tbv2/1uGXozDvznanzVfOW0p0qX3ebLpEgdqOCASC8dwfRuz1mSgClcz?=
 =?us-ascii?Q?CRB286VBGFQGMY3EWdJqkIp8LK+PssmUbsRSTk2evHP5JU7RjXOovYnVQE/Q?=
 =?us-ascii?Q?EESGnpc+dfQozkRZjeSLSCdGoB1phLhy3biUUqcVcbqWoXEWrafzYA2zZ9Jr?=
 =?us-ascii?Q?fFlY30ZUFDa2VCoDvcFW4J5SSzXebOxu6sqCIsUwULc9aKh0a+3II4hVvUBA?=
 =?us-ascii?Q?jGLBlWpXcwFFzYit4YOzapYupGRFFrLBDItQkSyoxdNVgcMAJOB56G5FK67m?=
 =?us-ascii?Q?6t6auBXRXHdSWyJZPAwMo8V8hv31a6cQrvEIk+rIbHlAJ17HJ8kvoYz+Ulrd?=
 =?us-ascii?Q?d4BchmfaOkozZv5aI9J6a10CwHtghklM7p3KbiCeOEtsk/5nXJSCxT0qRJ3j?=
 =?us-ascii?Q?S/RKP0ysg8SADdAjNGAy608MptpXNZeOLQVBwHu2uvNCHhvamngsDXX4nEuQ?=
 =?us-ascii?Q?9YNynSfM7tIa/U8YDfcs57FmdfFWtZzpC6k+870bzofa+C0ZGmzZ8uFDZCu8?=
 =?us-ascii?Q?/nJMSDjHPJLS2aiHTEvC4fVyIdDr0eypQa1zuTRlIwTOV6Jgr0BAjCibMydq?=
 =?us-ascii?Q?AsdS0dRGaMD5d6y3QMWf3AIRR6/VbRG3fZS9Uiq/Stv97k9b120EAVn7/h5J?=
 =?us-ascii?Q?gILefPTd10J2w1XZ+1yYT+cYFiXEp1cPkSwEPEnHghyC7WX4bsYfSqxgSFa0?=
 =?us-ascii?Q?c3OpjCdv8bb7ON4eW8WDqSEwpW9yoXe1xOYMRD/Hwl1EMch05TruyuPichUz?=
 =?us-ascii?Q?Bcn2yLFskLO3rdY1Wvu2WIp+0JyQEpymFKLTTAbYh7WvEQVAhxKQFAiZU1mc?=
 =?us-ascii?Q?hYzB4XVGLHiKlKOiggCTPbq1vYYNrwQXZgXk0Ku07BfDenR71vE8veiUhbUj?=
 =?us-ascii?Q?eaxAkqgQPqHxl58wzIC6OH4u3uk27GQnllG3b2PULkeqWOMa3Lg4JpyfvlFM?=
 =?us-ascii?Q?vNNqeeXzCAMnTr2AFWvpXvd+86FURTgpbmfny5KMGz0YYcKTKsPYElVabSnm?=
 =?us-ascii?Q?oxFzl8LvMy64WSYVVanz4rotJbXsMwR0PNxcLG8p0MddXOBkpMJlDZTJWLZQ?=
 =?us-ascii?Q?LpYPtRUDvboGywHQONr+LLMAUv7BsKivLAO+XuhsZL4QTvK/BXDK85z/Qdf2?=
 =?us-ascii?Q?PdIzwGkPf/CAMGviTFax5o+Y1cpVyIxrOBoo0CKgsdiWimSP8NUnDRfTUwgt?=
 =?us-ascii?Q?zg3IPieYg+k+DPX66twGPGeQCvLIccpz4sAI0ZEywYmFC64YDKYoapFkQsYR?=
 =?us-ascii?Q?DYuNvKQ0QRVY96uEZYEWdJ7HRkWNAYKlCN4gtmrtdr9sxWiPrSo1HvqqFfBB?=
 =?us-ascii?Q?V0A9evJUTw=3D=3D?=
X-Exchange-RoutingPolicyChecked: nkxcOv9bfuU3eewa0RysTj4aA5P4K3ykH15I0YZc12zeJTAZ4zzHn2D2zqm85/SiA4951c4yNmDNZGrX3A5CpUPj0qT4/jf7JMsPN8o6R2SZQuYQWd11//hH/eTO5RY0wyP3rcDFeAlreuTbmXdE5D+M4xKYxL00/LJy1el8DZ6if9DEW/JlfvqAHJC8cYFisqTzOsWyqPHNoNx95Ly4lw5OZVUTowi4D6mlzjaNJ0c09z+MrAk4RLsKJk9Z/VVsJ+deeEzeDgm4CgDhE9RiTbHegOPNEd0vGyCxUFERD8v/v41R/+oIyFWLx6SosDg/jWDQNYgjAqcLAzWeMTRbQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 842d11fe-4be6-4a16-49d2-08df51fc8ce0
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:48:44.8470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /92VS4leRk0ieSOyNVNmemAjUlqhXvlQ1GELNP0L78eJVOrq4/kuqQJM0y2/wwKYZg0sdglZRQr3GLLoNE11Fw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF818092190
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 04:25:21PM +0800, Sohil Mehta wrote:
>> [Severity: Medium]
>> Can queueing an ICEBP #DB with a payload and EVENT_TYPE_PRIV_SWEXC corrupt
>> guest state if KVM exits to userspace (for example on a pending signal)
>> before injecting the exception?
>> 
>
>The window seems real. It happens because patch 2 leaves a queued INT1
>out of the vCPU events like INT3 and INTO, but those don't carry a
>payload. So the payload of a #DB that isn't saved still leaks out, to
>userspace or into DR6. However, I don't see how the guest state can be
>corrupted.
>
>My LLM says:
> - Without KVM_CAP_EXCEPTION_PAYLOAD, KVM writes the payload to DR6 when
>   userspace saves the vCPU state. After a restore, the guest
>   re-executes the ICEBP, and the new #DB writes the same DR6 bits
>   again.

I think it can be guest visible. After a restore, if an interrupt is
injected before the guest re-executes the ICEBP, the interrupt handler
can see the wrong DR6.

I am not sure how severe it is, though.

>This isn't really my area of expertise, so I would appreciate feedback
>on this. Does this seem worth fixing?

I think it is worth fixing. It isn't about how much impact a wrong DR6 has.
The logic of delivering the payload early should be explainable, and it
should only apply to hardware exceptions. Software exceptions, including
privileged ones, aren't saved/restored, so there is no reason to deliver
their payload early at all.
