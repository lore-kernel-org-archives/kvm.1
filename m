Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796193273;
	b=42H3d5F1Ssf+Q/PktNoRIT4LjOw4cqQOqBF+OKnsuMC52OoriDES6483koWEVMgjwzCK
	 wBamo+Gq+LcW4ABZ2TrDzOw5ugE8khar+4VI6bAF1c15ay2NjuVBOWLz/WRuZYD5qpjFH
	 miGWrwDEJH11aAb4zUlan1rHqD1fqJj+MhZrUDwDs04DDAee66xHP1htUY/tDTC9c+LPj
	 mRd8ET1YZxCJnXJi2ognIa6j7If5qIji3KCOXMOKMRii9bgfGGeBteXKNs+kbfcRIZkXc
	 voZ2ms1EF+BkoFOCBBQDm9hj/YePm49pfrOI/FDmE68oOO5+VsvdNlXAMVtGJ1v+ecw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193273;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lGawHYif7UDq2qSYJR4rlAMwrlaw4hg6WpQV55+DfDY=;
	b=p7Hq5ehP4VwrSAYUXYDnVwhqKgKZ3jV1/IEwAdDuUA2NXnZAIBCDSFsCCvXqsdb7BzZ0
	 gxp2nxQ54PcEmC7vagNVd/VGEqVNZna7pQkol1k8mmSdupKWvNGwq7TrJAu043/bFggfs
	 BIKnTf+WtNfNkAFB7aA0MSibnABbSLe9ffC8ejfLI3FLyBEz1ZGj74khoNWpbZC/iCl89
	 5k3jYqPm/fEh8nzFc3XOyHpyOGRgAkBchSN9kFOZR4CYcOCweVhGoOVUib+iVW3M7QTsv
	 lnjlSYVsHVy+/ie8a2NYAnT7TCG9HV5GzNhFKWyu+UJuHDNXsOgivYzCyUdXCAr6jKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K35MbIuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.42
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010042.outbound.protection.outlook.com [52.101.56.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AAA606A322;
	Wed,  2 Dec 2026 06:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AAA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K35MbIuJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HmZad+5WBphcMEJ4AIXLUAqLsG3eaeOsRLdIwbnRmScDKV/DkaTApSQWFFXoJpZn0JBPQhmkXD6m04RwnzQKQfR1WrbmS5mMgm/FI5b/l6jTkXAokVu4TH9Ih9oJ7f8dLHa0WIUHVKKXiGLVM1W/9K4xsDw8+5Yzd/Fqcezhzs4jNGzc1OikZasFGZFN93HjAYL9rmxh2JqPK9g12weFGTXV1UxgyQq6kO8r3UceQcODGXjgzgGYz+XjQ0/ucZDX+HxD+0IOBV6E1hcQSCLqKg9NAfHls4CiMBdeGBOkK/ct6yw8CbstVeA6oKfd1Qd8ngqtRGnraOcKibhTSzuZWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lGawHYif7UDq2qSYJR4rlAMwrlaw4hg6WpQV55+DfDY=;
 b=wrQpACG5ut1e9Ba8cAxZMR9FjZvpvVnta/g9YFJpZChX3QBxDFFWQAHn5YEelcaNOFeKwHjkwzQDWcvPai1Ni3TYRN6O1M/2px0mTYtvC9e3MKCbxjnhS0UI1h+O65k8XoKVTt54SLd9+Fo0Y269eQRVF6iUPPIl58Dx/GVm/wCYM5SIIfn+sTCg3FU4Fdi1CJJ3c7zvBRDBk0MBe5ODL/6VyNDNgUYzIrU8hNx0/8ZniFkOOL8k2whR94RKpY3PpsuORjYmQWMu6xWqTrOPG/ZsTHm/RynWm27LjYkSv2cz2OEWwwtImryeIYoCsXqJxoiqYtmOm8TTqNNMZ6kKCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lGawHYif7UDq2qSYJR4rlAMwrlaw4hg6WpQV55+DfDY=;
 b=K35MbIuJx/krgyoWkNJMy+8SLWZGDmsI30s6hKhW5YEJd3rR5fUcF2yC4F1hlvJMsXzKoP1SdtI1B1XIQet8Bq0Zha+z/g7eSAr/kgNG99zwicaI9k7ATgxMtHze2pL7/FRuRt680kOMTQ+7z/7R5SCTuYNm87GGD4RaeIPKJxo=
Received: from DS4PR12MB464383.namprd12.prod.outlook.com (2603:10b6:8:506::11)
 by SJ2PR12MB8739.namprd12.prod.outlook.com (2603:10b6:a03:549::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:34:28 +0000
Received: from DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57]) by DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 06:34:28 +0000
From: "Agarwal, Nikhil" <nikhil.agarwal@amd.com>
To: Ian Rogers <irogers@google.com>, Alex Williamson <alex@shazbot.org>,
	"Gupta, Nipun" <Nipun.Gupta@amd.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, Yi
 Liu <yi.l.liu@intel.com>, Nathan Chancellor <nathan@kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "llvm@lists.linux.dev"
	<llvm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
Thread-Topic: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
Thread-Index: AQHdgbkNFqB7wxWll0iAMqf8soe1OLdJSk5Q
Date: Wed, 2 Dec 2026 06:34:28 +0000
Message-ID:
 <DS4PR12MB46438300ACC938717EFEF654DF9D4C2@DS4PR12MB464383.namprd12.prod.outlook.com>
References: <20261201172554.1402224-1-irogers@google.com>
In-Reply-To: <20261201172554.1402224-1-irogers@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ActionId=ba2c4cfe-c507-4e62-80d0-db6d84a975a2;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ContentBits=0;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Enabled=true;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Method=Privileged;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Name=Non-Business
 v26;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SetDate=2026-12-02T06:33:20Z;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Tag=10,
 0, 1, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR12MB464383:EE_|SJ2PR12MB8739:EE_
x-ms-office365-filtering-correlation-id: 7c804cb7-f09e-4fe4-128f-08df503e50df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|38070700021|10067099003|56012099006|11063799006|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003;
x-microsoft-antispam-message-info:
 KLruMLUT0GHrujwRo84PvdB3JLr6kHPaV6YgELayaADp8GMN/1oGiMZJ9iaI3+ioTGzNS+XCA0a6N/78e3A8Fn4BLV3+TlRtqZtKvGP0PJcjLZ3TXG+zVy5M08XrWb4tasbF3/AP9GEOTe7rQVPLca6nKnAIWCFcqTHGX7xX5g/O6UobgC9KoA8Iy8q8mHPoI1B2sBqZuu+5W1fo+o+uij3QlwzV9ZDuQuNdUhZypbu3LEM27ZFsJvXJsc0fj4sIoAvwoby5pjSaIh/nme6ID7yipF4+mDyVX2uofv3dZvNOnm5cz9WLAJhv+W2ZnBVc1WzCZxVoPi8CjA+r4V0qC7R0k6AyeJjDc4tQWy6gvbS88A6s/oWTxjehEn/qxm8f2RjNqqSfYwX1oFbKrksSLbHBXq1WlKMZAkiMha4n3N3023U+4h0/sor8xej8FYPnDZUoozU75w/l3n4mzesMODmKZVs1Kyc/S9BCmT9MoC2cPuI7sQjosjYZrxpGTra3IvoCN/kmfv/DvY+32qO+27WzlbK42uX8hruQy2W2tZaPHMoPUQf8kHQga6OzQggR6/CRzRT1WfcN9CIkVValYp+tlExoHHYCZyMbU9hM2jF408tKeASt1J7ZmCL+pKIg1iN3EHBOFWmVko9Hf3fVsLv6gqNnLoesq95fI8jguffMZ4BYOMrPG4jb0yXGsmPzSjEeJXe9phbqQbr8jf2DI5nTo4A2T4UJqdpFB6C3Le8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB464383.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(38070700021)(10067099003)(56012099006)(11063799006)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WjVmOWE2LzdERGpVVytsS2NiNi9mWTB5d2hxVGIrZ2FEaTFDd1JkVWhNVlhq?=
 =?utf-8?B?b3NGQUtrV283aCtPVmYvTk0yVUd3eURoNVlZY0dvZUhZSm9kTEx0TzVacWps?=
 =?utf-8?B?dlRlZ2xvczFSeGgxaTIrWmJUck1PNkJxbVlQVEd4WG1NNDAxcGxIUG9tNUVG?=
 =?utf-8?B?Z2lNUUptaEp1NkdYVXZtU1NISGVVNE5iblBjNnNlQjJVUEpmbDQvZzF6dnpk?=
 =?utf-8?B?NjU0QzAvdGxTY3Bsb3Q0d2hwdWovVmtaTXVkSURsYjB4V1llazBQc2g3TS9U?=
 =?utf-8?B?NkZ6bFJWZFlzSEJad0FZR2pvNlFCbFYrVmNRV0ZKbzMvOEJUNVJnYjlHQzVR?=
 =?utf-8?B?cHdNU2J4K2FwS0hoVnJjckNUWm9BUVBsb0lIOTY5MUdCMlpMR1dOWlpMOUlL?=
 =?utf-8?B?Q0pZTndmWERvQmZmWHRYRVVTSTVMQ2JaYzA5NnEwWVRVbjJyYndPUnpmaGhS?=
 =?utf-8?B?OUd1MlIwMVBlMVQwSGgyRGJrRzhNbEpUUDc3eXI1dGRnOXZKM09OSDRlY3F1?=
 =?utf-8?B?ZG5FY2xZWkg0ajdVZnVBM2w4NjVwamJXR3lBbmVyWXM4aVQwaFlwS0x3aEp2?=
 =?utf-8?B?RTY0TGRqQlpBQjhiTGR4ZW5Pb1RDNjFFN0hhZ2lDNkhpUTRnKzVSZGFqRnJX?=
 =?utf-8?B?RXZvSFY2ZzF5ZXVaUk5GRHJNRXNWVEZPNUxMYmx4c1VQUFR3UzZmaW53YTYw?=
 =?utf-8?B?c0J2djVIUk4xMGYvOWZ6emtlWEJwRWhzZEpsSXhGd2VZUVVIY01kSVViMGVl?=
 =?utf-8?B?SGo0TUJ3VVdXMHNLWVpnTXRvaWc1aFVFZEZqbllteHZaTllRamtkeWpHUzVM?=
 =?utf-8?B?TjF6SnJUMG94WktveGxrcnp5eEpWT3FRMStveGtIY2VHQ3VZS1l1ZmkyQ3du?=
 =?utf-8?B?OUJvWjVKanVzRVg2K3IyZS95a1hZYmZzTnBjWk1reUZzNER4UkMwUkhjU2p4?=
 =?utf-8?B?REljYkRXY2Z2a00ycUZxT2JnVUdSV1E3RXBMRkIyS2pJOXRhTXFsdEFtUVpr?=
 =?utf-8?B?VCtydmZEbUg5by9GUC9KUGJsMnhCMjV4c3RlazZ6V1dzWStETEVTWEJRa1NQ?=
 =?utf-8?B?elBFSVp0RDJaRk5zTnYzVVZndUFVbjNrOHVKV0NSRm9YN0V0bkYyV1dmcEI0?=
 =?utf-8?B?TGExSUhxekVZcVdac1JRTHdJNFhwelZOQnFJZHNSZ2FiWnB4VHJ2RUFPSnI4?=
 =?utf-8?B?eTZNMGhwM3lJNDlRTnZ0b1FjMU05UXFiK25YQ0VhU3pISFcvSWoxU0tzMFl3?=
 =?utf-8?B?b3J6bzdIbXRnMjFib3pvVE5yYmx1UXlVM2FrQUFZYzVUQmxyY1g4V3laQTNO?=
 =?utf-8?B?RVV0ZGx4YUlEWExKS2drU0pWVzRvVjlPWkJtS1pDSVZibWJKNkVEZ01TQ0hn?=
 =?utf-8?B?YThXQmkvR3RwU3dwcERxdmtudDBvNUgrUUtld2xVSWNQbTN5QVVMYlZHQnhQ?=
 =?utf-8?B?bXJOa1hVd1F0R29qQ0JCZVVicDQ0elZMREdPV2pIY0VwK0VjT3JVaFhncjVS?=
 =?utf-8?B?bm4wTTJtNE5lei8reDU5WkNibDNMdTJoMkRQQWlBMUFONmlaN2E1TDNPMWM5?=
 =?utf-8?B?ZnlpNTljWllaL01pYUxuVEUwcW9SQUpOc1pzVnBUeGRSbGl4MEQrbC9odHhP?=
 =?utf-8?B?SkZ6VnRHTXdqS3ptZk5tV0o5UFpHMHpnVDJUUGF0MEtDSlh1OXZUdXFMUmRJ?=
 =?utf-8?B?bDVJOFRhRnl3V0twc1lCczlYVm9maDBOc3BDdTdUcFI0V0ZQVTRRZXArUzJM?=
 =?utf-8?B?WWhkWUx0LzdDRy95RUpSVnlNQ242aWpQYkZNek1JMnVib1diQ0ZGUFpwb1lF?=
 =?utf-8?B?Q2NEaE5NSTJmdGFwY0YwUFErM2gxUzdzQVVFc2FkaW9qYURvRXgxMjVGc2FI?=
 =?utf-8?B?VlR4REE1Q3RmY2FoWDhmSWFscElzY1ZaMHVwWWh0cnNMSk5sVFRpTmZSM0w5?=
 =?utf-8?B?eTRnVEFYOVdBYWZGYXFwR0dnKzZscVl3MFVrY0xQMU9WUG9vSEV4WkJkVWxz?=
 =?utf-8?B?Q1pTUVNMVDFCUUU3N0w1b0d0cFZVd0Rnc0docm9XcmxTMitNRDNneFRkUTdM?=
 =?utf-8?B?LzNaK3hLaWFBQ2UrS3ZpWklqU0l1UTFEMXdNS2lsUHRZNTcrU2paS1QrazRJ?=
 =?utf-8?B?WkhwYm9ZZ2pKWUE1TGk5VGtYRnlKdVE5WUJiS2ZrN2l5TUNSVEVPZm1QekNo?=
 =?utf-8?B?cmVTajFzUFZVbGx1ODZIdXZiY0J6bm1yQjgwbkdsckVTcTZFcU5xY0RkdDIz?=
 =?utf-8?B?cDNDZWprdm1GV2Excks4a21QbXRaNnZuQXhxZ1ZBNTlzcWdCZXdPbE90WnFK?=
 =?utf-8?Q?EBXBKhqKCG0vlx6J67?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB464383.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c804cb7-f09e-4fe4-128f-08df503e50df
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 06:34:28.4741
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7IDnfDk0MRCJJAHuj2bpsfPbBmbz/pj2OVYbo/xhzANQ1iTbQQ+Xyo9w3BYxIieo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8739

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IElhbiBSb2dlcnMgPGlyb2dl
cnNAZ29vZ2xlLmNvbT4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1iZXIgMSwgMjAyNiAxMDo1NiBQ
TQ0KPiBUbzogQWxleCBXaWxsaWFtc29uIDxhbGV4QHNoYXpib3Qub3JnPjsgR3VwdGEsIE5pcHVu
IDxOaXB1bi5HdXB0YUBhbWQuY29tPjsNCj4gQWdhcndhbCwgTmlraGlsIDxuaWtoaWwuYWdhcndh
bEBhbWQuY29tPg0KPiBDYzogSmFzb24gR3VudGhvcnBlIDxqZ2dAbnZpZGlhLmNvbT47IEtldmlu
IFRpYW4gPGtldmluLnRpYW5AaW50ZWwuY29tPjsgWWkgTGl1DQo+IDx5aS5sLmxpdUBpbnRlbC5j
b20+OyBOYXRoYW4gQ2hhbmNlbGxvciA8bmF0aGFuQGtlcm5lbC5vcmc+OyBrdm1Admdlci5rZXJu
ZWwub3JnOw0KPiBsbHZtQGxpc3RzLmxpbnV4LmRldjsgbGludXgta2VybmVsQHZnZXIua2VybmVs
Lm9yZzsgSWFuIFJvZ2Vycw0KPiA8aXJvZ2Vyc0Bnb29nbGUuY29tPg0KPiBTdWJqZWN0OiBbUEFU
Q0ggdjJdIHZmaW8vY2R4OiBGaXggbWlzc2luZyBkZXRhY2hfaW9hcyBvcA0KPiANCj4gdmZpb19j
ZHhfb3BzIHNldHMgYmluZF9pb21tdWZkLCB1bmJpbmRfaW9tbXVmZCwgYW5kIGF0dGFjaF9pb2Fz
IHRvIHRoZQ0KPiB2ZmlvX2lvbW11ZmRfcGh5c2ljYWxfKiBoZWxwZXJzLCBidXQgb21pdHMgZGV0
YWNoX2lvYXMuIFdoZW4gQ09ORklHX0lPTU1VRkQNCj4gaXMgZW5hYmxlZCwgX192ZmlvX3JlZ2lz
dGVyX2RldigpIGNoZWNrcyAhZGV2aWNlLT5vcHMtPmRldGFjaF9pb2FzIGFuZCBmYWlscw0KPiBy
ZWdpc3RyYXRpb24gd2l0aCBXQVJOX09OKCkgYW5kIC1FSU5WQUwgZHVyaW5nIHZmaW9fY2R4X3By
b2JlKCkgLT4NCj4gdmZpb19yZWdpc3Rlcl9ncm91cF9kZXYoKS4NCj4gDQo+IENvbW1pdCA5MDQ4
YzczNDFjNGQgKCJ2ZmlvLWlvbW11ZmQ6IEFkZCBkZXRhY2hfaW9hcyBzdXBwb3J0IGZvciBwaHlz
aWNhbCBWRklPDQo+IGRldmljZXMiKSBhZGRlZCBkZXRhY2hfaW9hcyBhY3Jvc3MgdGhlIG90aGVy
IHBoeXNpY2FsIFZGSU8gZHJpdmVycyB3aGlsZSBvbWl0dGluZw0KPiB2ZmlvX2NkeF9vcHMuDQo+
IA0KPiBBZGQgdGhlIG1pc3NpbmcgdmZpb19pb21tdWZkX3BoeXNpY2FsX2RldGFjaF9pb2FzIGNh
bGxiYWNrLCBmb3VuZCB3aXRoIENsYW5nJ3MNCj4gcmVxdWlyZV9leHBsaWNpdF9pbml0aWFsaXph
dGlvbiBhdHRyaWJ1dGUuDQo+IA0KPiBGaXhlczogOTA0OGM3MzQxYzRkICgidmZpby1pb21tdWZk
OiBBZGQgZGV0YWNoX2lvYXMgc3VwcG9ydCBmb3IgcGh5c2ljYWwgVkZJTw0KPiBkZXZpY2VzIikN
Cj4gU2lnbmVkLW9mZi1ieTogSWFuIFJvZ2VycyA8aXJvZ2Vyc0Bnb29nbGUuY29tPg0KDQoNCkFj
a2VkLWJ5OiBOaWtoaWwgQWdhcndhbCA8TmlraGlsLmFnYXJ3YWxAYW1kLmNvbT4NCg0K
