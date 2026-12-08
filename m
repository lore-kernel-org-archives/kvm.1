Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.151.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744438;
	b=PHUCpP3FCP+ihrhLR6OQsgzhUbkP7+NXUCmvK+3DwMQ3IO8iFu9MeYpezvvDG3fLrjC7
	 GWdh4ns1/6v5sdXaw0GIIO+dKF5dPBrJ1rNoUwcfmAEZpFu1G4/bFzpWvl0YyrG91rfth
	 a/HpLaH6k310oQC+ZTaJqEwRVkmrEMN7nmn3ZxxkK+xKCFgo0Pl7hI8FMcor4OXQXrBAN
	 TfRUtAZHNcxTe2hBatqS5AVxZnuMYkQHyrY6CqPN/2qzG7KTFihBxpf2KNuizHtxGNUf3
	 tse2LVK1QKctJ/D2/pCL4JrPwV6Hy+q1au8QQUNBoyl/F3VUVZepZQrInod16C1pRTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 x-proofpoint-crosstenant:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=cwz60v2n2r7rp9P5XOroNHq7+aG7votQ2wHyieQETVU=;
	b=ImLY/HPYXSZSkqa2DH3R51MLwaOfqOb7uf9PvkJ065llfxc96Jvc9RaoaTu9MKtRPb/c
	 SWSO05ZPKNATZ7qTOs6LJ7O2ysYv233Ell2SUsStZNcabjc656kAnWrfOa3dN80lWcgg9
	 0yxfRKyPQdFUJWcUB0Fc0Yo3QzfahaXgXVXlNtJVEkMZcstAN1zCLf9ciCfX6+9tDgTXC
	 +c/+uUJive+Tb44ktgWknBIljUePzTgxFVnsGsynoKhqjIP25Iq71TNLlf3/ulRkPkDp8
	 FPA0+2oR1jQ9sQtMSinh+JKYNQYKALS3JqRkI5XbQ0y61Mck+y3Ftmnh0P1j3ST5f4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nutanix.com;
	spf=pass smtp.mailfrom=nutanix.com;
	dkim=pass header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=SLw5SZ9b;
	dkim=pass header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=FapwXrhO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.151.68
Received: from mx0a-002c1b01.pphosted.com (mx0a-002c1b01.pphosted.com [148.163.151.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F36D606A6BA
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F36D606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nutanix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nutanix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=SLw5SZ9b;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=FapwXrhO
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
	by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EkvSP3649541;
	Tue, 8 Dec 2026 07:40:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint20171006; bh=cwz60v2n2r7rp9P5XOroNHq7+aG7votQ2wHyieQET
	VU=; b=SLw5SZ9bhnEpJWHFR8QP32lMqrNfw/YdS9iHDJI++eYrnxbQZYH2ug3me
	ZAW1Xzo/f4rLi6J+8mqtpowllQN3j/eyBG2VxUZHfgqwOQkYAprpcecUpnVm0Ap0
	1j/xTBh+MyCXyqB+FeZaiapDowmARdP77qwKj6BtXTLZc4oM1sSGLlA7UIgqzDJJ
	D0cJtJvbCsPUp3mNhFDVVVWMHiqla0hJfpakyfXhv9RinBCrWa58uWl+i7tn7E9C
	62KKtX7AF82SWVPfs8vzjtYdpnNYuM0fygQFVw1YpmHfbFz7DbVWkan2LiC4Q0eO
	3/xCSRub0Fla+9dDbT/iZpxfwafNw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022123.outbound.protection.outlook.com [52.101.53.123])
	by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuh3mr-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UdEYyiqJRQVXGgHpm3fSCTXu6AkQI9YAV85ajNX/HWk5R1ve7hf7TQX1FZ7xxNSbV5LRXmNBJ/fb7tfarIgV/8LduSEeEsSdjaf5y8S/VUu1AobXo++BAHN05voJ5UN7eSMD+AmmqWGZx3q6A6i+z/9xUcnuD0CbtE8cp2NIZ56y58kq41lGWYEmFs6mDhRpTwG0mVEoJytWoyiXyQ53WlcVlv1c8P/R59auOwUwk8kXXlgd3sHUbzWzxzi6Qcxr+PPmMBi1lbE8lNXQQNiowIgLTW28f0w0u3/qLFH9maG9wgaBVi+LtmeFeGEBYelD4Gyo03MreVUp7+xtzF6DvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cwz60v2n2r7rp9P5XOroNHq7+aG7votQ2wHyieQETVU=;
 b=YSf1hX+woE7vAjbx3uQKoIrMSnq65I01av/eb4cvgnVS653CbLxDnwHify4WY2B0eJ0qSW/pPEKwwwljMoK2i5PGoZQwIgG8XcYOd3rEL9ru7H0bXHzF5hJE/2MgDfrqSMhFsjyGk+Fq95pjNgG1gf3ULM3lNkRAQce7dSZVdhFmZXsIH3/+W9A+vI0Gl/FKLUt0JYnSjYUh5oaBGohd5mdoWCBxUS2U4rNU4JiqeBhdN3VA1Ta90lqC2V/quZrjfHNLVkFsNNCjVvFNXuvZVNzAYYZALZJymJcofA3NVC6p2Vyly+1bbbyuldHwgTLCJRTwZz12U48nT6icoGndVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cwz60v2n2r7rp9P5XOroNHq7+aG7votQ2wHyieQETVU=;
 b=FapwXrhOnR9tb4w3TXnJMCutBkYavP4zZxEUOh9u2DDf2FW8DcMpDHpX1vsxMCK1B4MNYNBdBz+8Mo2wZnThQ/LSQS/8sqhKDYuCnY8O1Zz/MUQEnRS1UYsBuoyx5AGy0vWAAaRCpKSyv17t8Kh9kmvZoPygcWEclYVdtOrub/3xuI5J4LXZv9+VH3kF1SRmN1CgnHBuzg37dtCUvIgjxN35K2zQbUrj/Ton0doU20mrOTQqq8jZvu71nefhTKIM3e92ngcb0p8U+070juGeTvnkI3ePUYctfAD5PUG1eGJaLgYgni6fr8UaoBQ2qn/hxQxkqz3f9QkohQ3bAu6t5Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:09 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:09 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
        eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
        pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
        eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
        skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
        jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
        Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 18/21] target/arm: report 0 as supported for ID fields gated by vCPU init flags
Date: Tue,  8 Dec 2026 15:39:33 +0000
Message-ID: <20261208153936.1773531-19-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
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
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|SA0PR02MB7337:EE_
X-MS-Office365-Filtering-Correlation-Id: fa856e56-7c9d-4a2e-6f2a-08df5541899d
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|56012099006|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261026121527099003|261022075727099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	Vv305vwDFUPTYC9FlYQUqZgpWkc8oJDA0GjuqE7oBA6BTob+0Irq2kreYPo0V/Q6C4OP2TilNfO/fFaNw/kdwpcNh9hPEi8Mtr0Tbt2NrWcep6+t/z5YlEo5SIGxMBYD8CCjiFOEb++SLWg07l9xd2BJIYUZlay7i9DYr1A0ORR8wmY94ysApmzdyvfFWMhhfJ/1lN+I2hvzAIIwRVYGTDOEGFkujPZHn76dUJF0XZW6Z36Zhuz5muOIg71DOqvVIitwdL5C0ymK9yrtpUITUEJq2VPzGB1bPDawdn/ckdIGByvPhsvVrwGk4yVm5aMCcwstB0tAB4l14GolVet5t4KYfK6H9+EU5Rmp8hl2Eo2r73mZj5ld2V7eiRX5S4+vW0RD9E42jXqYQG+17fxAW8uEwrL6NfJDKPaaJaoGXm35W4YRXTkhmv0KnJg74UopEewoL+eTrgZk5gi8NP3u09XLE53fq0q5HT06R57d/G1Qr728G0YkZxtWEfP387vFHFvDxoIsB05m71TwMplB/mFxzwpl9bNnrW7lB0kMQqHfyr4ENuoQJvqciMoNhBbXT6pXU49Jv8u6mhOykbD3hEOtc5KDrQwvMOk1hjVwRg2OFKVIYkTCE1jwsh2+ClzTOCe+JlzOCy2d8ulEkKgZ8fV2NFBa+Ft92B6zd71l0Oc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR02MB7564.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(56012099006)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022075727099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9Z2KecStdg2z+r3d3agG4BD6O951PS0aNp0FIEdqdfOu8AYD78EBsLSJ/N6L?=
 =?us-ascii?Q?MEkfhqiI7TZQWNrXXNXuIQycrEHhFkprRdot2f+Dyv1D6UEI+5sM7krLvqI8?=
 =?us-ascii?Q?amO7Ifb+nOiQyKRUpgUnwmPqykiqE82Dh73m+gO3ejY/pa9VOugd9QXAbDUm?=
 =?us-ascii?Q?9RqfIcnckGS2uNDaB3u5WROoWeHYW0hkkzuC/hRr5O2BnqXVYY13sr6Eu2lD?=
 =?us-ascii?Q?I2SrfDlMoN+ZlUKTkNe8/N9m+vo/g+rQMeM5Kmidw3vEdX+ALGEimXjww2H9?=
 =?us-ascii?Q?Pfww//TUVEn/wz4+zsF5WuoOsiKeY+P7pZ4HNahCvCFKYLWoQe+ianJwIb/k?=
 =?us-ascii?Q?vXQhTMmCwHQxxnSHHFl2DHG+8dtHMuAkNP10OIsVvl589Rqt/4jljbWGzG4i?=
 =?us-ascii?Q?xP9pPf2uaF7rTVi9Z0BLKzzGK0Vc8q0BjFdl4Rg/J/7vGiz7wbF1kofw/qgb?=
 =?us-ascii?Q?Q+otgR1wTrmUZ+4xTaYkiuLWiKNiZCrbQIWOkYuQWBU7iVOwSyXGCrt3jfCm?=
 =?us-ascii?Q?6X96I962ALAkVo/0QkXag+Xa0b/Eb5aeOybY+ktzZsVXSUMJFEjxO2v6/s+I?=
 =?us-ascii?Q?inegednkLwPjRX+mfQdq+pPB+om/nNCiNs8pm3BwqYkfF4ygxLZ/ioTMDCVj?=
 =?us-ascii?Q?nHPfyEhI9t7JUm5w9LTOXluR/kWbz6UENjq4D48/Whzkqfil7Zsg5xvYXcX9?=
 =?us-ascii?Q?CcDKf0yyy6ZU1B4ZGVO4KKBnBRv5bd+G6BZcqjR8e6yNDGLeVA4cKHOtV8mz?=
 =?us-ascii?Q?W8D7UG7WdHFd/snFYt6SAyWBZTuoBGyE6wa7ZqcpHmrqrjpFSwQBTXU5Zg1q?=
 =?us-ascii?Q?ObCIDg+/2at8VZOUfmr6/BlVsOOcT6lPpufbje4kcyKPns1OJap4TjuC3TEw?=
 =?us-ascii?Q?nZjX/eqXAvKx6d1cSfCu6Atj0y3j6GHgNL0EaHTE3gHTC64ZI+jUvtGBqTBe?=
 =?us-ascii?Q?fiA4lktSA4/JdbzmdHSywemAGE4sTALUeC6bPM0W0BNieZ0hso0oYxGnQuvZ?=
 =?us-ascii?Q?0wEGTo5/youllYYzkZDeGQD3+bkbZ5pUGQtCstyYDcshMrdWjYUfyAZJLxAK?=
 =?us-ascii?Q?RchWUZw0lqXYVP+5rqZV85SL6cWLwhJ5WdlkM9DOrdy1yQ55HrKF0PTAKYLz?=
 =?us-ascii?Q?Zpr4mKH8CFRog1fQ1XbAy2WrXq48HXEpQxEQ/exyJOKN8/ef1Zul1UNkDBcM?=
 =?us-ascii?Q?l6y1idLK+72Jm3Bi6Wudm31Xz5D+NPT/e70wZw7TmJBMtKXJ8jDoJ63SLccn?=
 =?us-ascii?Q?ypF+YVtJdoqy9G2DMc2dWAtXbUub2tK7UhBYpF80kDf/jr4BDUOUcRpXzZpB?=
 =?us-ascii?Q?3WaeOoPZ7+HqBM5OW7dsRs/I+tPh0rv/K3j1q+l/zfN+G/ppud9ZfRYFmtPN?=
 =?us-ascii?Q?AKw8f2cOw+cyhx0rta4rQh0gO3eF3XsNKxOsMu+K3oHx+RNm+HnJkmn4OIvJ?=
 =?us-ascii?Q?AWMLOjDjGeY8qPXGxDiOZagYVPte4GN47mKxCNDh492f/vocmyzU5gxieiwf?=
 =?us-ascii?Q?qk4Hwj6UHOHNs8PBCyx9QYF49XcmDc99OfNRXvkb4fGVp521UC/FshakzuPY?=
 =?us-ascii?Q?qh+IOejIrBLsp+rgiMKOt4NKaDiGip64TD5yzst/zOUowhTgIetbKJKQf6cT?=
 =?us-ascii?Q?xdIbdUvgwDcA2TI+NElrPkO9mBG6jPhKdZlPQjRKf89QKzYn0hOCL04z29I6?=
 =?us-ascii?Q?O3hizPR6aSJdpe5cPOSP+A0Hn2UVHddrWw04D83n6TcB5yy5l0czq+K0D0I0?=
 =?us-ascii?Q?lmtLnARmpRMBdGvDH2YOfQvcg4+gOMU=3D?=
X-Exchange-RoutingPolicyChecked:
	L4gBkWTRXPUf07Yw6XSK3h/Y9LvI1dS9+rABcq3je0GRBA9waZ+CMc7EN1GVjBNva5lp+OFBzc8dxVQ4Pk4bWMIYSgReu2zRZq8ka7AZiCZNZfSnfbf5yksyzi2ESSBn3kW4EES1k99/e7m8y6zCyIGV7BiTSgp5tDBsg5063KHO6PZYYDEojNeyqNtxUFkJ281Ed8o6aFrcm0ZYrdW6epAosJNUvDH8HtvWWhnMlQC6mwEBIN66tKjyW9OdtdVz32/upx6zzcM4lOoyCCy64VSfMTWtOlhdHdKuVygBToz7zatML1zr7RtoJoEtzct/RmxG9Sl+je1OJCbfoQZhsg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa856e56-7c9d-4a2e-6f2a-08df5541899d
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:08.1917
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6GnoDKXYT4VS67/zTYnQlRIrfA7JqTJYWiCb+uzZeXuEJSrCyNyqOt4H+SAHtV3cnwtQScE9JdEpLvARb+rBlvhEOLDlUCMyja39NqRl/fU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX7o6808qDOUmz
 H5Rji/DP58kez+uJsOqu9dHjfYeuLo7YrMaFhPMuGiWFfXwS1uWgcVlT7vGgYFWArXEkEFliVEn
 cJ6BMcmWED3/v99qvrRAqFffgQ0lnA8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX4S9qMCOQ4yob
 7pkH7PVuIrUQHBelusp8m8KevNr7Ua+wrjA75y5b/TOCHGy74O55Xi82qLk/nHFXyE2t1CD/Z0i
 VDPjkNTJMFibzjA251U0RL22UfCBHwZxGYWyypt7P6X6IGM8/MDHuQ9FLQXtovKwoQUR2xX+yMc
 JXmi3BUvf412kLa4OP4eByBr5vFoe2xrYPq2TZh1XJOHo0uFP0nbfZgx0yI6mMMkLnvBw6I23Qv
 w/6tw7RSa6lloD8qGI+2Ijyq2pKaI3HOeW6qfKG7cpPxF3ugJkvXBALr0Yc66BartWnbNjRVu7t
 0Sq38DiLb0FeW7njBYYGHVivJQ37+4E6FLv96ekf9J43XGjrwFDQtuD9n/IBAE2oMtMK31me2eV
 IrLKgCDnpKz9Ah+/D2oLLiexveJ0Uhqz/LdMFAHyjh4bdUB1FN8Kox8eLNvy+mEsT7jCE8xJJo/
 MnarAr/26vfJEQBoePQ==
X-Proofpoint-GUID: JwzbNz5AXApnfkPaCptLsWqo9YH8RfU4
X-Proofpoint-ORIG-GUID: JwzbNz5AXApnfkPaCptLsWqo9YH8RfU4
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b1824dd cx=c_pps
 a=8Uv1ePJK+YeJzHcGDdU98w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=YCwfj-deKaFJJ7BRDloA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe

Features like SVE and PAuth and SVE are configured with vCPU init flags
and hence the writable masks for those fields are 0.

The supported-values list only shows the enabled host value (e.g., 5).
This falsely flags a model as blocked, even though the features can be
masked by omitting those flags during vCPU initialization. For these
fields, even if KVM reports them as non-writable, we explicitly append
"0" to the list of supported values if the host value is non-zero.

We can only do this for SVE and PAuth as those are CPU-properties and
MTE and EL2 while being enabled with flags, should not show support as
those are machine controlled.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>

----------------
Changes from v4 -> v5:
- add PerfMon to kvm_arm_field_off_via_vcpu_flags
---
 target/arm/kvm.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index fe7104f295..cad4a58826 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1338,6 +1338,28 @@ static void ranges_add(GArray *ranges, uint64_t min, uint64_t max)
     g_array_append_val(ranges, r);
 }
 
+/*
+ * Some fields are reported as non-writable by KVM but can still be
+ * disabled by not requesting the corresponding vCPU init feature flag
+ * (SVE, pauth). The supported values are derived from a scratch vCPU
+ * whose init flags may differ from the real vCPU, so for these fields
+ * '0' is a supported value in addition to the host value.
+ *
+ * Intentionally excludes EL2 and MTE as those are gated by machine
+ * properties (virtualization=, mte=).
+ */
+static bool kvm_arm_field_off_via_vcpu_flags(const ARM64SysRegField *field)
+{
+    return field_matches(field, ID_AA64PFR0_EL1_IDX, "SVE")   ||
+           field_matches(field, ID_AA64ISAR1_EL1_IDX, "APA")  ||
+           field_matches(field, ID_AA64ISAR1_EL1_IDX, "API")  ||
+           field_matches(field, ID_AA64ISAR1_EL1_IDX, "GPA")  ||
+           field_matches(field, ID_AA64ISAR1_EL1_IDX, "GPI")  ||
+           field_matches(field, ID_AA64ISAR2_EL1_IDX, "APA3") ||
+           field_matches(field, ID_AA64ISAR2_EL1_IDX, "GPA3") ||
+           field_matches(field, ID_DFR0_EL1_IDX, "PerfMon");
+}
+
 GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
                                            uint64_t host_val)
 {
@@ -1349,6 +1371,13 @@ GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
     /* A non-writable field can only ever hold the host value. */
     if (!writable) {
         ranges_add(ranges, host_val, host_val);
+        /*
+         * ...unless it is one of the fields that can still be turned off
+         * via vCPU init flags, in which case "off" (0) is also supported.
+         */
+        if (host_val != 0 && kvm_arm_field_off_via_vcpu_flags(field)) {
+            ranges_add(ranges, 0, 0);
+        }
         goto done;
     }
 
-- 
2.50.1 (Apple Git-155)

