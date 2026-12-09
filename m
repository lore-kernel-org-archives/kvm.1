Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778612;
	b=jXF495OVlmKDSJKsfD0vBytxsJl7PMHKENSsr2UsOrWpSYEN3N5G8q3jx07SOOolivbd
	 KMDHvynNdzp+BSLD5AVzxJicCRdaODwcZgTgYRpFUWVNHgkqEkprl/Irm7S9JMc8CGj14
	 5rqhRrdyEauHsr5Rf7B8JxzzAiJ5zZ6yTXh9HDlQ9KwWi9CJMZobLTwIyHX31GTeWPBEw
	 2HVjLjAlvqT2Ji9o/krFlVkMbW8VWGqpFjcsx7sJHYPUyn8msQp9RQwd+MnqbRRVpvwu8
	 lGL6TWnosBnLBxHA5WrXl1XefMgAs9K904y5KxgDfiUXxNIxIzNBAydnY9Ian3rsFTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778612;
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
	bh=8806Beebhmu813erteDQWG4Iey3cCO+W+atJJVobQQA=;
	b=NRUJ5cPyhnkFl7Vv6X+JVkRyblbb+RtWU+6Du8332PEnXyWxOiG3MhGDmEflEUOwS/b8
	 WPo3ZBBvW4chhHrShsz1bpSuXNhuMyRPiN2ZJjfI+GYy8YtXnsEumvpDUhaSBTno4EdS9
	 +euStnJD2foiiXtNuCVqYbDovpQv/+AHcZTIBrmMEHo1rxETk4jwt+NFb8npDnasODYra
	 MamawkgF+jALTIISvXJDCpQXtcdBzThJjRusPQerrBw4NE7ZyEeJwErnEmyFK54deN6BT
	 uO0qERiUTiFgta0W3cdDSviGln+x+1DYFl9IqrNRq8+URwLX/TpYen6YY7DFzuY3jGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNVr468R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BBB606A681;
	Wed,  9 Dec 2026 01:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BBB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNVr468R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796778614; x=1828314614;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=8806Beebhmu813erteDQWG4Iey3cCO+W+atJJVobQQA=;
  b=KNVr468RNGsA44WaYxYBKM9T4rkokHgUVGLeMS60JF+M0ziSRT/Zwxuc
   UY8tsptqldjUaz3h0TO6gmgGuR4V8dnPHeqUzehftvREtTgZFRUxVzE2N
   SeuD7SPSOl26GZehM/3kFrv7kgrHpLiu1SRpSSIfPTAeCcvdPmd75krcB
   mCgL6z1v0+nZ4Iz5Ce5xzYt8tZM+Y7fbkJoYkz89N78hz+ME5uaMKaXPc
   m+Cz89ailx1AGCbTwDOLSjzyILfk+l9GjdIqQPFImTiCkSZxz3cOt0cGx
   cR/3GIMP8jnF5dwtjg9TOpsCzMNbl1QrAGgUaju4DK15GFmEyzc24hYIs
   A==;
X-CSE-ConnectionGUID: s7rMwVMGQU6Of1edAoco+A==
X-CSE-MsgGUID: RXhTZ7+vSreNFnMsS0vABQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5718844"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5718844"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:10:09 -0800
X-CSE-ConnectionGUID: XmaZ9u7FT0ufEnlZrrU/OQ==
X-CSE-MsgGUID: XII9TfoZQHWJbBn4O6YDnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15274544"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:10:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:10:06 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 17:10:06 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.21) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:10:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rN6stx6xRw4uR4FXMQqBgMMzBB28xpZdvLsnPTbrFyzunvF25MhB35yyfFIVAic21xFo9C+/ZK8mkJj73XCx9mvt7uogFp1U5YZeAaA6xyeUldY1qJmwBE2b+sONa8a+6EWe7oWQ2Ze6JuQGJfp3s7e5gGmN/5kE3g66Gx7tMk3BqcOAI1g8ZkWfUCkXopp7wTbcoUW/lHz30NMggZBEaq9nGRjunoNVc8tuZO8snsrkxz9kv7hQpT5hdg/hFbs6StTEHbz0BtJh99TpIim9XuvpB3eeO+a/ri1rXKibiTT/8OL+QXtzrYPKd37hsxnua9rnyr8V8iSg5+a5umpvdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8806Beebhmu813erteDQWG4Iey3cCO+W+atJJVobQQA=;
 b=a3OP2vfWk0v5j5IhnFh6aAPocnNKYliwPIPWASJw7oqZk9Vje6CjxZwctoJNAZ7tVWNALk8qSEVRA4r2SbSoEEbCX5BiaehD35uKHmY/FUUp146jSvL5M1IbtrBpzXg/phxbDxbqwjNJJeetm1yR8gG24WVnCw//MmECO+vgGcHDptmWYeexnm+MMNG+E9XP8dZyx4RL8Xu5Uqcr23wrdDhZBznx9hZciLbc6fTkBEkDLbkjWUA/rNjveBy61cx7XQY7997ayrdADhNp8RdxWZkwg5aHabST2gQ3wVl3jmfZy4TUeGAeYZtl1qbJJTjsft/ka/t045+E4kbS15PmDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by DM4PR11MB5280.namprd11.prod.outlook.com
 (2603:10b6:5:38b::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:09:59 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 01:09:59 +0000
Date: Tue, 8 Dec 2026 17:09:55 -0800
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
Message-ID: <axiqY_n8T2XdsADs@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: BY3PR04CA0013.namprd04.prod.outlook.com
 (2603:10b6:a03:217::18) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|DM4PR11MB5280:EE_
X-MS-Office365-Filtering-Correlation-Id: 66641c74-1936-42c0-6205-08df559124ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|261009223027099003|18002099003|22082099003|261021121427099003|261026121527099003|56012099006|261102123227099003|10067099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: xbiZd0C+eoQfXBM/VChCsMw16ru5WluRY/ZWL8SwjTRv0QtLE4wT785y+nUkisAKeEXH8hX5STiEdpzKgS2gCb2OVD05NzswTd6CIe1tXBi5DgaWbwOcnhyR54g5RJpS9E85JHxYBKMk34Obd67+PGZIr3hMeqUE2oB+4GyKaIr/sNIWWM3kHieOPIKGmvoLp1qvLovMPx5yubrJQaV+cOSezLxf2lbwQxwJNClsG8KxbfHpeafJ6s3YOs5fo3v0KyGN+8FZiNOMCosh9bN5ZnSp0X1TAqrdeBtK0Gy4GQ7T4SqvUawhfoEEqFyZG4nodNSxwiEKFzS0BFzz1eQ11KrxnksovPxC4XWAcyIas7elbf35UjZpGjN2iMm7HpaYfL5fib0N0GsizjmOL0bHyqEqmbZq4ux+WH1sXdi0/wtcQgsywsGWEfcnNDFvDbzv3YaUro1DCFWAaknxZc9bLVW+J0bOuU0/obpVU53hxarNTxoGCsGZCd6lxxAX9bX2ciYgQ3I/JW2niZf8hQvSGwuKrdZqU+EX5JrZ6w0GrchGePGE4O5NXYhemciMIBcdOIk8J+KuQbYZ9/C1oGAAEq4diZvPCt8JSU6VSEjYchqSsISiUvRFhZpAaWwpqray
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(56012099006)(261102123227099003)(10067099003)(261022075727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?N2ARjeDDcy7otnjCnrcxH1q7WPYZQFpdWFMmakA26ZW9JVRv6Z0b4/NVC10b?=
 =?us-ascii?Q?0SA/xHJks6llr2SuLS24kf2yxbV/8/J91sU/ZLebZ43NE1b3AqcVdYGAQPB6?=
 =?us-ascii?Q?yeUIszZTqHAhdB9+17XZjhF9BbIINqMgI246p/i448pVkrhvNVpCweCWR9Zs?=
 =?us-ascii?Q?MXLzIAezJETuleslvdiDdA7JhTxKl39puayiAF24sFXAEI1aLgpeRIl5xzao?=
 =?us-ascii?Q?hH1WAb+zxDspfAd02Jbr1XL1O7hVjGbMNOaWQf5uqQ6plWBW3ktxWUH6CqoW?=
 =?us-ascii?Q?yCl3RHo/fRSv+kVAzNUKUSnB38SSCaScF2RJXklA7Nl7r+727FT2HeEu6ach?=
 =?us-ascii?Q?qNGRpI5EDOPhPnhoSHLY0yyDDbI28eb6SOq0aOBFD5lJcSNwNDw+mQ5gwVDU?=
 =?us-ascii?Q?EL858nj4XdaDHH0Axg/DRYlnO2YUZwJ2Maf2+59Mnou3xdgPhQFMwGJYREM8?=
 =?us-ascii?Q?F0Y+qtsSihM+xaibFXm9g2MvZnC/AT7Ka20EQW8rdHH0rALihZIO0QOyWO2I?=
 =?us-ascii?Q?63Gayuh87wGfDNu11tKEejaCIzAeeCV+ak3VO6Yf9ed6wSI0zN/GcONwebhn?=
 =?us-ascii?Q?F9ekghsmf7duGw49jZeepVhzC1E3n2a1PeEyusoi8bbrvfuFrC45zWe/dIcQ?=
 =?us-ascii?Q?Ya4iUGCW2AW6SwJMqswrXPFijIsNUZMjLDUAt3huGCc5ouV8lt4o4yZyNU7V?=
 =?us-ascii?Q?lxQVMTu5jlG4TI5oqNo1GRWcd4WvLgzyPZavPBsIPiz6MS2Ui5volZSHirQK?=
 =?us-ascii?Q?7W+FO8sKZaUOKGYHLcGfM5d2DuAN3/qRFN2+zDspvFfL/LgT6kS9cW8qtrqe?=
 =?us-ascii?Q?ukay30gUbrTukzZlFomdk2lWWyzmEFi3LUVmZzC1W6HnNFcnKGiOkK4NfR58?=
 =?us-ascii?Q?NpkPpOMrUQisUVs3VwgrrGsxm1/ePRey53kf7Sf2YOF3/sMwHunH6Z0yDIvb?=
 =?us-ascii?Q?q0+B1ITBtEMN9485gFcHJriqRbcrDx81aGq26Zq5PbG+KCO/Cj6abUkt4afp?=
 =?us-ascii?Q?ORbbv5864GFqQnJ+Ok2fNc9tZrCn+8iicvutEoswxldsnxmokiHadmrttDAh?=
 =?us-ascii?Q?N1RopaVoR3wH0IDsckz7fxfhoUbzG+xhcTK0deJgQZtIKY0CEDjgoq0mwRnn?=
 =?us-ascii?Q?U9yj0MoskcvQ6+3MqVCaFDQOjebEt7H57ArTRK+8wuL7pAP1un+8KAhSjLMK?=
 =?us-ascii?Q?+i0M1LvA7iIjhYN/O7hCGtQNQ69O+Yd6KSTDnVDyq2DHU0jaxBYbEU7Uv2P2?=
 =?us-ascii?Q?RzIlOvABUtbBlOohdMhiiYHLClfW5wl5O1He+HCu/bqKeQKsL/vlQ5bVJ8Pq?=
 =?us-ascii?Q?FjpVGBTqjHMlBnPtqwYnFlFprYFALyPC+nksiwkz47E1C1NijAM5QFV+uHTL?=
 =?us-ascii?Q?sXDuysvmSf6OlP2h2rkf/MV7kd4ENIJobRC5eewgLxxXOeThrORXIkqUQTdF?=
 =?us-ascii?Q?WO5p/mN/PCzF0c3XhLkjJTNMjhe6x4CHPnGBWT3ow6wepMT4S5lmsYmoDkw+?=
 =?us-ascii?Q?o3HdB+WY1CdojNhalQIkG1t0rSQNNaZYhzzFKyjpK4LybTSXRX10WK+O8eWi?=
 =?us-ascii?Q?GrGucWT5WJ2ertzW7lzdvouGb9zSJrN4ykGurvnij3GWH3jXEc84+TrWKUvD?=
 =?us-ascii?Q?h78jXjscT0qgdz+dWIjCW7S17eThuoUPiT3bIMN13ZPNV7Y9bTXnIXZ/Etab?=
 =?us-ascii?Q?aMBH01MhacOwphMLbqUxYdRLvEPBXCId7XgMo5HHJVvFRTuq7V/sGqQr0i9B?=
 =?us-ascii?Q?8RoNdCABqg=3D=3D?=
X-Exchange-RoutingPolicyChecked: XJiLaOOpUfPvToeNKsYhGHcbOccc0332gVYL3NlEftjRBaOe8fIgZCA5UhmyUHeaik7nXPe1spF/wQutHoeUoxCyu/Qj1fkoLI+VzDn6YETv+mL2ITZORkpKpinbjOIqdhi66OYv/iv4PYvu8bVgh4TQlO/4ttAF1ALCEM/iT1sZZ0BQrZxocxavBTR2h5R8j1n/i86sZxPDrQcUSYp0efnJsGW462XPT7nUcEQfr7zViw99RMb73e9dSSkbwnzpSCHaiYM3OAdhSUoVuN9dLJTvzQyDcHUclnCbOaegVJOdJsZpFpCJQ8jRDeRjaFiuRvum0ja65sjsR+aXogI66A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 66641c74-1936-42c0-6205-08df559124ea
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:09:58.9503
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Femw8zven5poI7ljlNLwzKhRBd+oCIu3eyonNFQP++vcDVa/heeI9ekVLshqpD7XKEahiL2D+B3vg+4SyrwgGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5280
X-OriginatorOrg: intel.com

On Tue, Dec 08, 2026 at 04:44:05PM +0800, Xu Yilun wrote:
> > +	/*
> > +	 * There is a 1:1 mapping between a quoting session in use and a
> > +	 * quoting thread in the TDX-Module. Since KVM guarantees there are at
> > +	 * least as many threads as logical CPUs, limit the number of sessions
> > +	 * to the same number to ensure there is always a free thread. Using
> > +	 * the module's own limit would make the ABI unpredictable.
> > +	 *
> > +	 * In a typical setup where TDs aren't oversubscribed, there is always a
> > +	 * free session since each TD runs at most one session at a time.
> > +	 * Otherwise, let userspace handle -EBUSY when sessions run out.
> > +	 */
> > +	session_id = ida_alloc_range(&tdx_quoting_ida, 0,
> > +				     num_present_cpus() - 1, GFP_KERNEL);
> > +	if (session_id == -ENOSPC)
> > +		session_id = -EBUSY;
> > +	if (session_id < 0) {
> > +		ret = session_id;
> > +		goto out_unpin_quote;
> > +	}
> > +
> > +	ret = tdx_quote_generate(&kvm_tdx->td, session_id, virt_to_page(report),
> > +				 gq.report_size, quote_pages, gq.quote_buf_size,
> > +				 &quote_size, &cmd->hw_error);
> > +
> > +	ida_free(&tdx_quoting_ida, session_id);
> 
> Why does the TDX module expect the host to provide the session_id, and
> given that the host just picks an arbitrary value and frees it anyway,
> what's the point of needing/choosing the argument?

My mental model is that sessions are a global resource in the TDX
module, and the session ID points to a slot inside the module. We
actually discussed having the module allocate states internally or
having the guest provide state pages in the TDG thread [1]. But now we
are returning to the host-based approach so the kernel does the session
allocation. In theory you could have more than one session per TD but
it's not a common case.

[1] https://lore.kernel.org/all/24a751d16ba0dc37aa7774df5739f39734cf9aca.camel@intel.com/

> 
