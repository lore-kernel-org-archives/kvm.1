Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079211;
	b=PtuOlFKxsjAa0MDu+kK/uWjehQPN4uhwJ0RQ4Qm6pnnzIQ70jH2c5SccyOQ+9wBTIscl
	 53+xJZql9ppNjJn/JEBl/stSlccqD7T+m1T0AWNYiSVMDfXyqEvdv2hFNzf5MFskOK3UP
	 CV5l8Zm5GYSsp7VCbOEw+Wo4GkMfd8gy/1Kk9XhPUDUwGzjRsrXKheQEKNBFHB8mC3cRP
	 r4IR2X3lcq+s8mNFcBQ2nbsNV5X3NES7alwBkX3xLUlR1B1WMZc9p+DIdmlp5SdpdbdIJ
	 keeeAv7frlqfW+ZXoacPK3ftEMb2Yjxcc1u3NhW0E8dJwa9a921zf1ykrQLUw90WQNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079211;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5WoheZDktpJqCvv6FW6e/1Di7fi87JumpUkhTuztjgc=;
	b=mQKD9f5OwgFNhRQaIjcrVbJgOts4bligLrulcWX8zr8ceTA6G2n5yNPSN6XCxGryMNqf
	 FIiEmLZONxsTvqCTO0zEjnzt1E5T6om5Bx9tylLBOFHs4Auw5NA4/L5NtuhiwgkwJugH6
	 UqRZxL0Iodt8DH99cTgQaaTOzWoNvlLCUzWmfrpBBjvTZx5BaLc7mFDi/snF0tXNsOMnW
	 vgZ4wd1YXGXWHus3S7422QBMrwRxFQm3JUZdbg5HcVeqHHyrZ5HCq/qgmTpTkZs69hgYi
	 B6o9Z8aAv81KeDmyzvIV8c7lNZlfv5QTv/DTDjzidje6TjXiNgxXOEtvxJbkqx1TYyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x4jQj6wr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.33
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011033.outbound.protection.outlook.com [52.101.57.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9777606A327;
	Mon, 30 Nov 2026 22:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9777606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x4jQj6wr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kq8dV+A5vYS7weFMQ4TocZwtpP7Hzjw3ugQul5yNmtMARGAwjlBzCeOyRN6WU56Z02j6ao4pfeeSwPeByfCA7ve7Yt7hdmQOmV558V2MTnAljjafUWg1ErmoG4BBSKjv1ukEDM0A6b95GgRUpHPkIW6LuYpI43KF//5fly4e9nrT+qLFyiuMqqK3Bvg5m87P43H+VpUckFb+GUhkgtycrABZtu8tI1uBefEUAwRyOP+sikoNfXRnSokZ1n9YjHSg/iHnEznnyGeYoU8ll5eIsWxn+8e/iJkRJ7/qop241dsbDEL14XIsz6E5nBnhkb82eMpBsBb71XIfR+zPy+yIgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5WoheZDktpJqCvv6FW6e/1Di7fi87JumpUkhTuztjgc=;
 b=XEzTnsr5VBDidIbRRc/zjcrI9iJ42ZZcFkxVbxYVU4b4oRckO47eEb2SAKaXeFo35yDnuES5WdCZqV3c6bbV4TU752WJtR1Bd9zDT8yKE6V7Q1zgcwqKfLt0jIoGNTfYR6Ew5rZVFTNlE7fjTwuLxQi1OOwfIUl4ole6zFOhgw0V61zIWxi1XmmAVrJZQgLwBDQJmfpJ1pHeUN07sAvPjsCR6MsNS7c0DhkCVvw+Hw7zlMrSSia8ZGAUxwjGMvPOD6XG5ccwB4Eew8tw5n5DOgteDGr0hUCq2jP8Jmq/2Q8LWuWQi6QxZ/14V4Yfc7ggAm2dGGAzLj1C7QQiwnVoVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5WoheZDktpJqCvv6FW6e/1Di7fi87JumpUkhTuztjgc=;
 b=x4jQj6wrbymJ/8nVCKYpi+cfMEJw93FGUMDqyFZbz3o3RexWMwSSbzPhfUTw6TmmhXzvy9Qb5JygcEIWJ5XRb1v0JO8SIp0CHG3GYfsJd7jITrc7lefn0L1mwWBxz8qX4nskHuYv+ZXlf8fd1Fm4hw/8GGGkQu6nYhMvvdw+Ec4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by IA4PR12MB233949.namprd12.prod.outlook.com (2603:10b6:207:150::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:53:27 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 22:53:27 +0000
Message-ID: <93385669-c210-4b99-a85e-0de930ece9b9@amd.com>
Date: Mon, 30 Nov 2026 16:53:10 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/sev: Handle DR7 accesses in the #VC handler after
 GHCB teardown
To: Ashish Kalra <Ashish.Kalra@amd.com>, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 nikunj@amd.com, Srikanth.Aithal@amd.com
Cc: kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <55e961099c4169dc8b3853d4b05a330c572e8b21.1796075019.git.ashish.kalra@amd.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <55e961099c4169dc8b3853d4b05a330c572e8b21.1796075019.git.ashish.kalra@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0P221CA0019.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:11c::8) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|IA4PR12MB233949:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c05f3e7-930c-41b2-71e0-08df4f34b6c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	bl+GHIVZ+5D8uzxVZGv6RuVpiOrYA/6oTAyv+s5TCwnoJJ4HADAnA39o7YVb8GO8Am0JL5TsV8cUbLb6mXH+YjQZqj5tw0Hc+yHJft+IZn4efD/GtT5Snwsc/X3Twm+Xdpd+AYEavNPLm+J9PrbTfAHAIxYyANFRFpMbV4386t3CQ4kGJAkGzt73CvWOK43++eDjEXLHF8Gpydoxg25x9YJGtNxpRlurD9H6mn6/A22ZHWjLVoxFcyomYpowLJ2xBg19sv3KnOV6F/HbVmv4+FzXI64jI2vIoFvJxbh4ItCRZo5tCGG1Q2JnxPySl4ty3oIWarMv4pnfrI3GMcj3oF9muUeGPAVgeNA6tb7Rbq1YeAKTt/Bn5YY2NOmHaZPbTBPspolY36cGm8ozzG4BLvEa3ri0I/HdM82KQYIxO/Qng6k9QJ6cyLalQ7WoYExilbTvaXw0h0xCoSDk7Y/6611+EvgXZMO2JjIPebGW/cyXCjDyiPczR786zHKI+tdseYMx9g7Pzna5kGQRaZ7HJGRZRQPkYRWZTV9lzUoPvCvhQLnf2y4eZThGKbAcJgPKzeHOeyMEJbCsF+IwFnJtfebnn0s30Xktv9Ih0tkKDXjfxLO73bnQMsMfVZn4UL6I2IWzd7mJoatcltdh8+wynSgyzK2L+GeoJELQObDp2to=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bVNtOVJSbjZoTFJUNVREWWhyRE5YbFNUN3RYNkJXN3o2VE1yK0FKdkJQS0ky?=
 =?utf-8?B?UlRPTXVmTUd4YnB3aTNCWS9SbC93VWFSbFd0K2dWNjJZSUZUOTh1VytUcElS?=
 =?utf-8?B?U29jUitUQlFvSTRKRFFPbHpKVVhOdEZzWisyZHkrQTdHRlNvUzYvODlNdU80?=
 =?utf-8?B?TW4ramNDMkxNRUZUSEd6UjAwQzBzUCt0a0VkSW0zZDdCWkg5U2V1Yk9zVkdI?=
 =?utf-8?B?bjdoNWVDMEo4TFVHbWZNMlNMc0JUUnRKaEZGOEo2Y3VaS3VvUmN3RVNDNnhO?=
 =?utf-8?B?V29mZ0JHV3hHUG16L09XOE8zbkNiVHdiNkZqbUp2cjl4Qm1WTXVBdUwwSTZo?=
 =?utf-8?B?QmltK0dzQ0daR0tXWGExNW1RNDZVN2tSZVpnanQwZnJtZkJ3YndOanQ5am5S?=
 =?utf-8?B?THBBUzRFeE9id0xnL3NGTHVra0VMTlRPS2R2cE9vOTdxdUluZlRadlAwdUlz?=
 =?utf-8?B?WXlUYWd6cWdXYlJzTlBjRFFteUx4RFBHa3dnUElINEhVeXB6d1FzYmthblRm?=
 =?utf-8?B?dVRPaVlUZkdmTUQ3cnludXFaQVFwVWs3QWpPYVVTOXpPdVFoTDk0aUFhR0ow?=
 =?utf-8?B?M0N5YjhUdEhjb3ZaSzRrSUpsVGRmRmN6Z1JkR2tncVcwdGtuVStlOVVuTTgz?=
 =?utf-8?B?UHdQc1Y4U2p0QmF2WWxNL3M1L2RwUGM3SHNLVFd2WFV5Q1BIR0JKcTMrZEdm?=
 =?utf-8?B?MGppZmNFdGJ4K3p4MFBXenJYUStLN1NFMTZVcytLWEFqYWpvUUd3TDZua2h3?=
 =?utf-8?B?YXVReHJ3ODVDenFMU3QwQ0VSckJXRWtoTmV5UlpQMnVVbGRMMVdDaExzK0hS?=
 =?utf-8?B?MzZ3U0M2aUdraTVFNDBuQzlENFM5Rk1nZmdJQXFRZE0xM0ZueUl5bTJaK2ZL?=
 =?utf-8?B?ZlJ0UU1jMUVBWTFZTU5vd2l1dFovZzhzdFhqblRRcFdNK2gvQ0ROZWV0bGVZ?=
 =?utf-8?B?alVidUJzU3VuWWNvbjFFN3R2VTd0WlFGRm43YXVWMG9OYTY1KzZjZFh1bUdZ?=
 =?utf-8?B?SmdLM0x1dTF1aFpIK2RaNjVpQkhpVGxTTlhJcnB2QVpZYzU3MjBWU2NCYWIv?=
 =?utf-8?B?c1dtaDZ3LzBicndRczNVUmVKbXJyOHJCcFlvM1ZhUnVkV0dUTTI2TEgySEMy?=
 =?utf-8?B?T1lpeUFrWEgxZ1E2VkhHckJxRWUxUEZhckM3Qkl1UUd1QnozMk1CbFRkcDlS?=
 =?utf-8?B?b3NlbUxldFZzUDd2dTFTcjgyN0Nldng3MmxjN09ocXI2Z0VmaEhCUWJNODJ3?=
 =?utf-8?B?c1IweEdVRjhuaGduZWdKamlkTVBNVWVjcXp5QmZOS1c0QjJKRjBWWlFtalJw?=
 =?utf-8?B?WFdEL3RSSmhpSmhCdThpemo1K2V6Y2crSnRYS0RINkVoemVGRjgzb2w3eVNG?=
 =?utf-8?B?UThTWHRZUjl5b1lyVzRrMUEzQ1dEbmhpa1lYbVJxYnhRbXFOWXUyMW9adjlj?=
 =?utf-8?B?M1EydjhlYjhNd3drR3JqNk1tanFRTDloUjFWTCs3bk0xdnhsVlljenJEc0VF?=
 =?utf-8?B?S0tpMGpnY3c2Y1pWbU5pdC8vbnpFOTVXYnRmc3EyVm5aYVV2L2ptSGJreUh6?=
 =?utf-8?B?aVVvUm5NNWQ4NDNXUHlYb0hiWXBST0JQUFBoSUczSEZORldwNUhHckMycStQ?=
 =?utf-8?B?K1JYam5WR0pBbDdsVGd0aWNjZ3R4Nk00N1ljNnoyaEhZMDc4dUVKeFVJVUNk?=
 =?utf-8?B?UEdrSHRwVDYrditrNU9vRUFWUDA5bFRiSDVEaVB1YzIvS0JEelNQNTFpbVdm?=
 =?utf-8?B?SVdRYVd5RGd3OG9pcnlIa2hIK2RvdkVyTlpWcmVDcDFZbHhYSGlvb3o5WURC?=
 =?utf-8?B?THNBZVlDZ1VVRVJ4TGRjMjlRMHc0a25yR1FHeU4rTkFYVnZKa1dtWmllRGcr?=
 =?utf-8?B?Q21Kbmk5c0dJQ21VT0wrUXdBdWYySm53T0dDQWRyWTkvT1M3aUNnMmp4aVl6?=
 =?utf-8?B?M3JmY1hPL2wySGRHOE5hL2NZbHZQcUlYUTdkUldzSlNCem9WTS9Ic2pZTzJP?=
 =?utf-8?B?QzNmZVMrcGFROXZIaWVhMTB6T0ROZnVubWppdTV4WXFBMXBLSEVqMXNxRHli?=
 =?utf-8?B?VnJOTlpBVEhUR2dqK0I3N3dqamZ6MVR1cGJEMXVSVjF0eDgyYWcxbG5QNjcr?=
 =?utf-8?B?RjFaN29uQ3F6TVdlNzdaS0JTWVRnY0s2STdqWVBPTk0yZ0tLNml6cnhrSUtk?=
 =?utf-8?B?eHhjeHNqS0NDYk41SHgzeDNhQmliRDBkb0RzZ0Vmd2ViM3o2eCtFT2NkZHNW?=
 =?utf-8?B?TlJCR1JHMW9WUk51Y1pjYm4yakk1Vlg4UE91MUhsNnZIRWI5OGtMbXlqUktI?=
 =?utf-8?B?MGRhR3V1TC9WZXZ4Z3F4cjhtWWtlRHdpWU9BRmZ6dW5VcEpNQ1VRdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c05f3e7-930c-41b2-71e0-08df4f34b6c9
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:53:27.5169
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NONh3RRl5SFRn1CpLb00Wt5k+/9i8SZ+/vUwlxbpQoY0YNmAUVysayyqoK4D97qx18S/eniskJgvh89Tc3bz2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB233949

On 11/30/26 16:12, Ashish Kalra wrote:
> From: Ashish Kalra <ashish.kalra@amd.com>
> 
> machine_kexec() calls hw_breakpoint_disable(), which writes DR7. On
> SEV-ES/SNP guests that do not have DebugSwap enabled, DR7 accesses are
> intercepted and delivered to the guest as a #VC exception, which is
> normally serviced through the GHCB.
> 
> By the time machine_kexec() runs, snp_kexec_finish() (called from
> native_machine_shutdown()) has already converted the per-CPU GHCBs and
> the boot GHCB back to private, set boot_ghcb to NULL and cleared
> sev_cfg.ghcbs_initialized. The DR7 write therefore raises a #VC that
> dereferences a NULL GHCB pointer and the kexec fails.
> 
> Before commit 3645eb7e3915 ("x86/fred: Fix early boot failures on
> SEV-ES/SNP guests"), __sev_get_ghcb() returned the per-CPU GHCB in this
> window. That page had already been converted back to private, so the
> hypervisor could not read the request nor write a response, and the
> guest treated its own stale GHCB contents as a successful reply. The DR7
> write was silently dropped and the kexec only worked by accident. Since
> that commit, __sev_get_ghcb() returns the now NULL boot_ghcb instead.
> 
> The GHCB MSR protocol cannot help here: apart from CPUID, it has no
> request that corresponds to an intercepted instruction, so a DR7 access
> cannot be forwarded to the hypervisor without a GHCB.
> 
> Instead, once the GHCBs have been torn down, handle the #VC without a
> GHCB: decode the DR7 access and complete it locally, returning the reset
> value for reads and dropping writes. This is safe because, without
> DebugSwap, the hypervisor only tracks the DR7 value and cannot load it
> into the encrypted VMSA, and the kexec'ed kernel writes DR7 again in
> cpu_init(). Only DR7 accesses are currently handled this way; any
> other #VC in that window terminates the guest with a new, specific
> reason code instead of dereferencing a NULL GHCB.
> 
> Fixes: 3074152e56c9 ("x86/sev: Convert shared memory back to private on kexec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
> ---
> v3:
>  - Handle the DR7 access in the #VC handler once the GHCBs have been
>    torn down (decode it and complete it locally) instead of skipping
>    the DR7 write at the hw_breakpoint_disable() call site. Any other
>    #VC in that window terminates the guest with a new reason code,
>    GHCB_TERM_NO_GHCB. (Boris, Nikunj)
>  - Drop the Suggested-by/Reported-by/Tested-by tags since the fix was
>    reworked.
> 
> v2:
>  - Move the check into hw_breakpoint_disable() through a new
>    snp_hw_breakpoint_disable() helper.
>  - Drop CC_ATTR_GUEST_DEBUG_VIRT and read DebugSwap from sev_status.
> 
>  arch/x86/coco/sev/vc-handle.c     | 35 +++++++++++++++++++++++++++++++
>  arch/x86/include/asm/sev-common.h |  1 +
>  2 files changed, 36 insertions(+)
> 
> diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
> index 954df836ac65..f13c6c6769ab 100644
> --- a/arch/x86/coco/sev/vc-handle.c
> +++ b/arch/x86/coco/sev/vc-handle.c
> @@ -873,6 +873,32 @@ static __always_inline bool vc_from_invalid_context(struct pt_regs *regs)
>  	return is_vc2_stack(sp) && !is_vc2_stack(prev_sp);
>  }
>  
> +/* Without a GHCB, only DR7 accesses are currently handled */

Move this comment to above the if check of the exit_code below.

> +static void vc_handle_exception_no_ghcb(struct pt_regs *regs, unsigned long exit_code)

s/vc_handle_exception_no_ghcb/vc_no_ghcb/ ?

Can't this be a bool return, too, like vc_handle_exception()? That would
be consistent, though you would lose the ability to terminate with the new
termination value. Even if you keep the fail: label and unique termination
code, then it simplifies the call in vc_raw_handle_exception() that I
comment on below.

> +{
> +	struct es_em_ctxt ctxt;
> +	long *reg;
> +
> +	if (exit_code != SVM_EXIT_READ_DR7 && exit_code != SVM_EXIT_WRITE_DR7)
> +		goto fail;
> +
> +	if (vc_init_em_ctxt(&ctxt, regs, exit_code) != ES_OK)
> +		goto fail;

There should be a call to vc_check_opcode_bytes() here.

> +
> +	reg = vc_insn_get_rm(&ctxt);
> +	if (!reg)
> +		goto fail;
> +
> +	if (exit_code == SVM_EXIT_READ_DR7)
> +		*reg = DR7_RESET_VALUE;
> +
> +	vc_finish_insn(&ctxt);

Add a blank line here.

> +	return;
> +
> +fail:
> +	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_NO_GHCB);
> +}
> +
>  static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_code)
>  {
>  	struct ghcb_state state;
> @@ -881,6 +907,15 @@ static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_co
>  	struct ghcb *ghcb;
>  	bool ret = true;
>  
> +	/*
> +	 * The GHCBs have been torn down (kexec). Check here rather than in
> +	 * __sev_get_ghcb(), whose callers may fall back to the MSR protocol.
> +	 */
> +	if (unlikely(!sev_cfg.ghcbs_initialized && !boot_ghcb)) {

If this scenario is in place then __sev_get_ghcb() will return NULL, so
why can't you just have ...

> +		vc_handle_exception_no_ghcb(regs, error_code);
> +		return true;
> +	}
> +
>  	ghcb = __sev_get_ghcb(&state);

... this right after the call:

	if (!ghcb)
		return vc_handle_exception_no_ghcb(regs, error_code);

>  
>  	vc_ghcb_invalidate(ghcb);
> diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
> index 01a6e4dbe423..197f31cd0b98 100644
> --- a/arch/x86/include/asm/sev-common.h
> +++ b/arch/x86/include/asm/sev-common.h
> @@ -209,6 +209,7 @@ struct snp_psc_desc {
>  #define GHCB_TERM_SECURE_TSC		10	/* Secure TSC initialization failed */
>  #define GHCB_TERM_SVSM_CA_REMAP_FAIL	11	/* SVSM is present but CA could not be remapped */
>  #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
> +#define GHCB_TERM_NO_GHCB		13	/* #VC that can't be handled without a GHCB */

s/GHCB_TERM_NO_GHCB/GHCB_TERM_VC_NO_GHCB/

Thanks,
Tom

>  
>  #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
>  

