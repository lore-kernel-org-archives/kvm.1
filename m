Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259248;
	b=ZOyxPHGcoTIoW4kxj2v3Bt/k+qTub5rYfH2u7ugbXooGScN8Q8rNgBWbXcNbdLHcQP1t
	 XvTSDmWjTgGA2Jvwk4GVt23yt8Ad3H1rnICz29s19oBdMTGJUyHXE7Zxo/xn+32GdrXk9
	 GnH2k/xOJUdRrnozr7uwB6n+uZvcP9Ahp2oR79ccdc2lbuB0W8+R3w0v5EIKo9yztbcn3
	 +FzWaagnEjSMJQ3OptLRRctmqAIQ82VKdrU7gx8t3NEwPtFWJ+UbAf4gi9ip3cy/n6ugw
	 0UeyuW36jIv2Xfii5KUuyHpvt1s1lfE16xw2NOcHgXLjoxTnjS4FUhJuV2xLh7Ge+Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259248;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=H8/NYu3KlJLfAMG7hCM7A9pqeg31wpbv/3TXbPoc6Qc=;
	b=xK1WDyGRHgDORxgDAygKJOxrvCZ627NSAauRGNbFzVrQeKpjTqxcnuTr7aha9Yx1aQ4n
	 /cWDFyAXjuC9Qw4k0AtzQQMdF4bXMXzGaqjIWB1686m/qeKmLUQJionvqmnRjfHRO3TEy
	 JVbvQcpsYfk40SM8JMfK2ZIbvnIwNrx18hnvGwa48AcPbYuBxFdRH14xqIN+rfPd0JL9b
	 KOyWa6J5/LqCWPGuLNq51WfRuRmDu4enP7+c/NdcZpDqhPVQQGlRCg6Rfh3CMME8CFnzg
	 2PwGeeyOeNodPcvUrh46SyIL36rtu2rVcSnXhZkYtFK2BkqgA3SL3uoASzZYvJx9Dyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=N84Qo6e1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.37
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011037.outbound.protection.outlook.com [52.103.12.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A56606A31D;
	Mon, 14 Dec 2026 14:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=N84Qo6e1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Devihg+wb0KYElFoKTCFZU347tIufNq2f+PNyeY5IDWR/dlUDjNbx4HFUu3ECDzAVv7aaksvWPxXc+QkVtE2KKI1kbz/MTc3orRGkUYeIzudhMaR+YPnlCD2uwDff/yhC9FvZKJFGztJppZvCFtEDHKBeCbjdF3/qJWFzwWMQiOM5svoWj+lN7bpJrLOv64ltYwTbN9B61OtwGIE/AIf21IvemO1+HbDsOcT7KG3wTFuAirxurTuEGTao/gYTt+/YqZdzeg106XpLQtbjtdhP4dY2lBsTTD/z9jQi5II5/3BK2lCcw4Qt3nojsbnR+UZ+0bcSoAa0eQCH0h+4NVMEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H8/NYu3KlJLfAMG7hCM7A9pqeg31wpbv/3TXbPoc6Qc=;
 b=vAJ3EP5iRCRDn1GL4ULNjSSsocmkR+isrDmU1J/toyZzaSC44VSYTgTIzFygKm8QAa/ET2Fh/qJvdBnqUpNrbpj7s7q01cTHf1UKh8Wx8R3dCrrn5tPOAV+WXUHkOoMoJdryESXoYmLvWJQ0BmNVqf3JTqyHMstWq9yfbK+EWoL3wIr50QffmM0fjHLPNQsTtvPob46G+huskLN0WdKZZi45+zvYgDPKZR/u6GsXFrzd6FGnkiVRVpmEMJvkGB+Cf2S1PzcfH0pfVqXD695n9k0gLCLsjFigPNcOxgQ9qKoy/buvL6vt4QALhutmQrPvHeWUF4+Ka7HrhDSLuRUJ/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H8/NYu3KlJLfAMG7hCM7A9pqeg31wpbv/3TXbPoc6Qc=;
 b=N84Qo6e1naY/CKIyxP3hhQo7weKt2YjrlpxDgRnHxWIV/gtV6MMsUpICorpSwx3wY8lBZqIBTiYYlCptioChAvE0MLvYsrUK7oiOKPNOtjQfL3gGx+I2hzhDhojdxSUKD3cObtGXOb+QLbTA4rhiolmvNwA6wsrg30GsJ2I6MFGWw6Z+6CCqQ2zlVK2IDoz4ceT3HlSnWuvXg4N5FxiPZyh641vP52SBLmwvNFvHcfcmByWoihq/e3YwSwPN2J43RanEohvUZ+4ErCG7BJ6M2OzlX28UZJ196chHfhL/feNrekud3rVoHP4PC9/4wjwAERYx5ldlJz4RDM6yy7/G1w==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 CH4PR20MB187194.namprd20.prod.outlook.com (2603:10b6:610:522::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:40:45 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:40:44 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "anup@brainfault.org" <anup@brainfault.org>, "atish.patra@linux.dev"
	<atish.patra@linux.dev>, "pjw@kernel.org" <pjw@kernel.org>,
	"palmer@dabbelt.com" <palmer@dabbelt.com>, "aou@eecs.berkeley.edu"
	<aou@eecs.berkeley.edu>, "alex@ghiti.fr" <alex@ghiti.fr>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"kvm-riscv@lists.infradead.org" <kvm-riscv@lists.infradead.org>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] RISC-V: KVM: Preserve SBI STA shmem when writing shmem_hi=0
 on RV64
Thread-Topic: [PATCH] RISC-V: KVM: Preserve SBI STA shmem when writing
 shmem_hi=0 on RV64
Thread-Index: AQHdi9j3tIN68t/j6EGx8vp7enAtEA==
Date: Mon, 14 Dec 2026 14:40:44 +0000
Message-ID:
 <DM5PR20MB2134213F600DCF841FD0D2B0D2502@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|CH4PR20MB187194:EE_
x-ms-office365-filtering-correlation-id: 707e9428-0496-4daf-d2ef-08df59f03c50
x-microsoft-antispam:
 BCL:0;ARA:14566002|19101099003|25010399006|4140399003|19110799012|39105399006|8060799015|8062599012|31061999003|24121999003|41001999006|22091999003|15030799006|15080799012|40105399003|260806224601699006|18071099003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?gb2312?B?MERZY052SkJyelJ3czRra0V5SkEzSnI4OTFqdmJUb0pyVmxIam5xQlN3MlAy?=
 =?gb2312?B?UjZxVWkwL01DeUxtSVpOc2FIMklObEp0UlZjK3dXNTBkSHNoWVBZeVMyUWVC?=
 =?gb2312?B?M0FuT2tSTDdvaitEVGUrMmFzZ0l5dmxEVHErWDBRTS9xQy9Kcm42UXhXaU0x?=
 =?gb2312?B?Vm4yWGZib0dpZ05HM0podDZ1WEdzU1FrSEpqcDdTMjVhWlhsL0FtUHJ5R2xk?=
 =?gb2312?B?TWRWai9mYklMQnkybDJUSVZ1YmxTeE9FZjBZNlJwZGJ5TzRSZzVtSCsxMFNG?=
 =?gb2312?B?anRGUkM2QzEyNk9PWlkwVFlXMVB3bG0vSjFUU0o0RVdwYVl4VGRLUEt6bTBU?=
 =?gb2312?B?aVhXNGNHNnVueE9KRzBiQ2UraFl3UW1xcnB0MWRwdTNUc3JZb2lMMWcyekN1?=
 =?gb2312?B?SzdnVWE2ZnlubFdtQUIvVUkvY3BtZGZwbEp6YXMvSmxORDFXb1o1NjV5OUxU?=
 =?gb2312?B?cFZQeStyNXdFMjlFZDNMWTVHYm1ERDFHc213ZUhzVEpyZTBQMlFoMVZYdkls?=
 =?gb2312?B?ZWQ0QjVHL1M3cGtPV0hMeHFQQ3ZKN3VCL0t2TE9UYkFUZTRiMlhQMDI2cG1H?=
 =?gb2312?B?M2xWS05aVjVESGJjVVdDakFZdmdqbHVaejI1TnBJOEtmM3NlYkNGZXJZYWRU?=
 =?gb2312?B?U2s0TTJFZ09TMFBVQWR4eGl5NzhTWU4vQUUxVWhRT0lRRFc2dDFieEh5VkI3?=
 =?gb2312?B?OFZDZk1ZUnZleGQ5Wk9yeEN2VlU1ZnBmOFVVN1F3ZDZUbWUwOUF0RVBUSEtH?=
 =?gb2312?B?Yk5YaXQ1MHQ4c1hPOHdoMHB3RkxxbFkvRTdiNzVzblYwNiswaWcyK3ZiM2Vy?=
 =?gb2312?B?Y0tHMktqUll1d0ZJQmthSGNkRVAxem0rMjlpOVJIVC9XT1hqUjUxSTJVOGFn?=
 =?gb2312?B?azFZcVB1UjRkQVRTRld3aVhhTmw0dWtuakJ2NzZacHFYL1p4T1BkZlpib3do?=
 =?gb2312?B?U3p5UkVhUFhFdFBnbmovOURQN1d4LzRZMW1iR1Q2ZTQyZUIrSm5BaEdWZVlV?=
 =?gb2312?B?ODQ5cHZ1N2VkR3U0OXQxYkZzYlRBM0JIUlBPWTA0RjRDYXRzRkhROUc1ZVRZ?=
 =?gb2312?B?S3BHUE1od05YNGhIdnBBa0RSelA1TlVvTXlibW83Q0l3TFVxYUZET1R0eHBM?=
 =?gb2312?B?QlBHa3ptUWw5b1lhQ29TQmNYajRxWE1HOFpYRCt1S09xWmdJNGRNcVEwaXZP?=
 =?gb2312?B?T0F5WlBFR1RMMEpiNU83M0xsdWp3NjRhakNvOEVWL25tOEFnUSt6NFp0eW9w?=
 =?gb2312?B?NllTaDhxdkE3eWJhRmxIM2dlZGtUZXZrT0NQYVdsYnBiMGcybGpoR0QvRWIx?=
 =?gb2312?B?RFR3MGhYMFRVY3l2N0RyZzJ1dUxGZnZROXNwZk5iS3U5YjR2a2NCYm42dlZG?=
 =?gb2312?B?ZTZYbjA0OWttNTh1VGc4L25Rb3dva1Jpem5yL3g1TVJBeW0zQWg4VFlzc2RF?=
 =?gb2312?B?Wmt4ZGxhZExGWkJiS3hWalk0T2pEaWJFOU9GcW9WS1I1eHdwbTlFQmVrQmpF?=
 =?gb2312?B?U2w5bXgxOXVzbDUxV0Z1VHdCc242dCtKUkJoTTNGVlVYcHE4U3Y5QW9iR3ZP?=
 =?gb2312?Q?HdNhko/PQFN0E/NJPoKX2ocUQ=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?NmNFNFlKc05pdXl3c3kzLytKR1VaSGo4MDNBZko1N3JNdVh6R0lZODQ0eHd3?=
 =?gb2312?B?NzVqam14TDZFZVNUNTA4Q0IveUNJL2FqYVNJeTNpaDA2ZHloNlNOTU9GNHdm?=
 =?gb2312?B?d09Sa1dhOHV0Yyt2NVM0ZlZtRjVWN0didnFGbGd6dHNvVysySlhPNWdjWjg4?=
 =?gb2312?B?KzE3dTdXd2YxVllWbk9LREhrZDJTRDlhU3R5R05IUVo2dm52N280bVRyQWFU?=
 =?gb2312?B?T3RDcVBmS1dFQ3E0QjdJWEQ1dXF0OWNMUXNYNjdIa2JvT0JLTmNmMEdCZXdN?=
 =?gb2312?B?aEZTSkM5U3RjWGFnU3NtRnNkL0k3azkrNHhhZFB2aWN3UzBZOVpoUXRSQU1x?=
 =?gb2312?B?ejd6eXlpb0szOHVTbUsxZWNEUG9vSms3NWFhODB0ZkYzSkRnWmFxazBnU05E?=
 =?gb2312?B?VHNqMndMbTQ3bXg5SVRLVXM3T2Z2KzVlUGRLZThLTnM4WmkxeTZtM04xcElP?=
 =?gb2312?B?bk1nTjBWSlNCaGxlSzQ2NFdld0gvZ3VZQ1I4YWJYYjlVZHNCQzhiL0hGQzBq?=
 =?gb2312?B?ZE1JOVdZYmhRMXNUQjFFY1c2NlgrTnRldi9xcnZOQitmMGtkWlRmUnVZdnps?=
 =?gb2312?B?TzNrbWkxU2l5RHNzdmxZOFpTeUUzcFNBQzAvWE54TDVTZk1iVXpHYTBmeEl1?=
 =?gb2312?B?bmVqLzdaMkcxTnZjYkE1R0lCY1dHbnhjN3VieEx1TlREcnhJREhSTFNYWmxx?=
 =?gb2312?B?TU14ZVVKaytQWUJ0WEtYN1VqaXd2RG56RGRmNkJkQUNhU0ZqemRaUEhQdXhV?=
 =?gb2312?B?MTZOOVNBMlpMeCtueUZIUEJzY1liSWt3UE0vS1Q5WW5SaVVoTEdPdm03YW1Q?=
 =?gb2312?B?TjVlNlJGUE1jWTZBNGxveGhwWjVmSmVwNlRUZStuNk92T3VFeEFiM01QTE9q?=
 =?gb2312?B?UzJFMXQ2d3o0bVY1djVud3FJUm4rVzhWMGRTNXNzdGZUc1RsVkNnY1d4SEtn?=
 =?gb2312?B?YTJqTWJDV0xXeFo4aTV5MEs3MlhPRzVlNFV3d1cyeUZERndmNTFFb1VXdkRH?=
 =?gb2312?B?WHpyWTRiOVBINGVYSjZKSlZMNmlEMi9jdFdIQlNiajVHK0FPVDgvSUFMMVVI?=
 =?gb2312?B?eGZtZDFGMm95QTQwWEVmMFdDcUFQbCtuWTJVY2R5bGV3MmpQcXJsSDBtaHpW?=
 =?gb2312?B?b0MzTlViaVVpYTdTTVRCcmR1bmN0RjZhSWR4bFN6aW91RWdLWWJKUUFGYTkz?=
 =?gb2312?B?NzFTM0RwK3VBUVhPdld2YTk2NzlqMnBVR0hkSmR6M2E5WC9WandRNVA2SHIw?=
 =?gb2312?B?NTQ3c0ZWM2pVMlpUVWV3NWdXbWk2TXlmOHNKQUMyTVhwWldFNFNOR1JNK01z?=
 =?gb2312?B?M0xCanJ5UFlyNDhSRVFjcnZuK2ZkYVR1c2pXcEYvVFlkVEJSRFgxbFVOUzJD?=
 =?gb2312?B?aUswSVZCOHQ5S1FPcXhLME9hT0NuZCtBU2VyUGQ3bUJ0WWZoSlJsallKMndM?=
 =?gb2312?B?ZkpTUGFmTk91Z2l5RzNud3JFVDF0OGttaTh5SUJscGp5YlZyelc4aWRBVmlC?=
 =?gb2312?B?amlmNVpkYjk4b1RjZWxGc2FvTW5Xbi9VSlRWellsZXhsYmFWRHlnMG1HN0pt?=
 =?gb2312?B?S3FJbEdlcVMvR2NHYk84RCsyWTBXaDk5Vmh1dmt4VXhmNkRMcWdBcTV6b0dl?=
 =?gb2312?B?OHVwRlBxd1pwa25tSzZqZnRuQzJJMzFFWVVYYnl1R1k0TUQxbnNLdXY0TjVX?=
 =?gb2312?B?b05ZdnZHZUhkR0hOY1p4anZ6Z1h6OG9xYmljakNJQjBPMlNwem1xditzeWx6?=
 =?gb2312?B?dFlJdmt1S0IvY1M3NjA5YjR2VjRydm90YUJyR1Q3cWRzc3paalh2UHdlR3lT?=
 =?gb2312?B?TVpNZy8weUowcHkrNGNNRW4ydnhRYWRuRi9YQ1lpeHlxcm9VSnJwdk9DWlpp?=
 =?gb2312?Q?qF8DIWxafwxbL?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 707e9428-0496-4daf-d2ef-08df59f03c50
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:40:44.8784
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR20MB187194

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKSW4ga3ZtX3Ni
aV9leHRfc3RhX3NldF9yZWcoKSwgbmV3X3NobWVtIHN0YXJ0cyBhcyBJTlZBTElEX0dQQS4gT24K
NjQtYml0IGtlcm5lbHMsIHdyaXRpbmcgc2htZW1faGkgd2l0aCB2YWx1ZSAwIGxlYXZlcyBuZXdf
c2htZW0gYXQKSU5WQUxJRF9HUEEsIGJyZWFrcyBvdXQgb2YgdGhlIHN3aXRjaCwgYW5kIG92ZXJ3
cml0ZXMKdmNwdS0+YXJjaC5zdGEuc2htZW0gd2l0aCBJTlZBTElEX0dQQSBiZWZvcmUgcmV0dXJu
aW5nIDAuCgpVc2Vyc3BhY2UgcmVzdG9yaW5nIFNUQSByZWdpc3RlcnMgdmlhIEtWTV9TRVRfT05F
X1JFRyB3cml0ZXMgc2htZW1fbG8KYW5kIHRoZW4gc2htZW1faGkgYXMgMCBvbiBSVjY0LCB3aGlj
aCBkaXNhYmxlcyBzdGVhbC10aW1lIGFjY291bnRpbmcKYWZ0ZXIgbWlncmF0aW9uLgoKUmV0dXJu
IDAgZGlyZWN0bHkgd2hlbiBzaG1lbV9oaSBpcyAwIG9uIDY0LWJpdCBrZXJuZWxzIHdoaWxlIGtl
ZXBpbmcKLUVJTlZBTCBmb3Igbm9uLXplcm8gdmFsdWVzIGFuZCBsZWF2aW5nIDMyLWJpdCBiZWhh
dmlvciB1bmNoYW5nZWQuCgpGaXhlczogZmE5NjgxZWQ1YzZhICgiUklTQy1WOiBLVk06IFZhbGlk
YXRlIFNCSSBTVEEgc2htZW0gYWxpZ25tZW50IGluIGt2bV9zYmlfZXh0X3N0YV9zZXRfcmVnKCki
KQpTaWduZWQtb2ZmLWJ5OiBsdW5hIGxpdGUgPG5pY29sZWJhcm5lczYxMDJAb3V0bG9vay5jb20+
Ci0tLQpUZXN0ZWQgb24gUklTQy1WIDY0LWJpdCBRRU1VIHZpcnQgd2l0aCAtY3B1IHJ2NjQsaD10
cnVlLCBDT05GSUdfS1ZNPXksCkNPTkZJR19LQVNBTj15LCBhbmQgQ09ORklHX1BST1ZFX0xPQ0tJ
Tkc9eSB2aWEgS1ZNX1NFVF9PTkVfUkVHIGFuZApLVk1fR0VUX09ORV9SRUcgb24gU0JJIFNUQSBz
aG1lbV9sbyBhbmQgc2htZW1faGkuCgogYXJjaC9yaXNjdi9rdm0vdmNwdV9zYmlfc3RhLmMgfCA0
ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rdm0vdmNwdV9zYmlfc3RhLmMgYi9hcmNoL3Jpc2N2L2t2
bS92Y3B1X3NiaV9zdGEuYwppbmRleCA2MGU1MDI5NmEuLmU4MDdjNDMzNSAxMDA2NDQKLS0tIGEv
YXJjaC9yaXNjdi9rdm0vdmNwdV9zYmlfc3RhLmMKKysrIGIvYXJjaC9yaXNjdi9rdm0vdmNwdV9z
Ymlfc3RhLmMKQEAgLTIwNCw4ICsyMDQsOCBAQCBzdGF0aWMgaW50IGt2bV9zYmlfZXh0X3N0YV9z
ZXRfcmVnKHN0cnVjdCBrdm1fdmNwdSAqdmNwdSwgdW5zaWduZWQgbG9uZyByZWdfbnVtLAogCiAJ
CQluZXdfc2htZW0gPSAoKGdwYV90KXZhbHVlIDw8IDMyKTsKIAkJCW5ld19zaG1lbSB8PSBsbzsK
LQkJfSBlbHNlIGlmICh2YWx1ZSAhPSAwKSB7Ci0JCQlyZXR1cm4gLUVJTlZBTDsKKwkJfSBlbHNl
IHsKKwkJCXJldHVybiB2YWx1ZSA/IC1FSU5WQUwgOiAwOwogCQl9CiAJCWJyZWFrOwogCWRlZmF1
bHQ6CgpiYXNlLWNvbW1pdDogMGMyYmM3ZTc3ZjhhNDYxMjVkNmRhMzdhMDQ4NjEyZmU3ZGQ0YmUy
NAo=
