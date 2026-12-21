Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817611;
	b=XCh/A8O/dH0KGciYt9Phj01XI77n5uWAQ5c7uUBKg8ofJpLJ8xpAqeel3i/h+PXcFd3j
	 FNIEyJfegTjMuSh39rw1YdItQHcFmPZlK7Ivo9RCPGSl4706sPDwWNlMPsgOUVjxxzKfI
	 p85q1jfkEnWbV5m4TdnZYZuh2fIZdK2lnaraDhs6NMDTfX5RwVRygoI39U0EKvItvs26o
	 SZczYbc7XxvG9YD1w9rEA3wOAAqdhsqSzLdS4D3Ei5UIugFuyVravwWvOUpldnOp2abFL
	 BME2ECUI6NPvq3vHE+c37STO8qIGV0PLCa/Zt9HzZcnq5Jm/bdEKog7VfZCWv08T4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817611;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qBEGzYD5HVQstHjfrtNC1r4qeUPOGMnC6/lpPpTMFwU=;
	b=mgm+a76xDre+WvgiZz5XpnjALGEmk4hZou/ESuUijqI6jDQ2t+ukh6YjIimO73U8ke0x
	 WG16y87L0O9KfDhDJl63FtL64B3JEpzWSN3vqw39VLtmBcEwSWwoQ7PS06l+9NOI9Fl7i
	 E7hwBQMBcy8CFPdXmsZVy7a1bQr/r52YBTs0kD3xZJgMlLH3dOB7HhoAMTvx1a+TlPghB
	 YZKTDenBn7bTQHr+WxKHfuh1enqcQbUUCgc6hZz0LZb/fbWxLAxUcDx3MwdKdY/bP7W8R
	 lXNg8sYCaUl5t3tMT46aH5q9rG2BuExwzATZ17Dg1cwe0fY4MBxS5U19U8nNilPGnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BomzwHlo;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4C4606A31A;
	Mon, 21 Dec 2026 01:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BomzwHlo
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qBEGzYD5HVQstHjfrtNC1r4qeUPOGMnC6/lpPpTMFwU=;
	b=BomzwHloxLRwVwRTXLoHeEUDZeNlw3WPCbkOlGhi9od0eWQbsC4bSMOzgmzN9YjVb/Fdi1QJp
	XGrgLwogq1MM5uzQkIqV0obxj7H1vaMsMi+kjMlIoMpByGbtcYvW1ITSnZqYB6lCv/JizYv9afs
	peIxTC/qZEbElqtEsTsFuxs=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jt1KQ5mBYz1cyS7;
	Mon, 21 Dec 2026 09:44:58 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id 7511640578;
	Mon, 21 Dec 2026 09:46:40 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 09:46:39 +0800
Subject: Re: [BUG] vfio/hisilicon: two bugs in the migration restore path
 (with fixes)
To: James Widner <jameswidner2@gmail.com>, Alex Williamson <alex@shazbot.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>, Shameer
 Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Giovanni Cabiddu
	<giovanni.cabiddu@intel.com>
References: <CANY+HFdQd4r1NAkvw60mM=d755_xEWmN65drt7n76e0J3WvHUQ@mail.gmail.com>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <c4a94d5c-a0cd-979f-27ba-613e670a37b2@huawei.com>
Date: Mon, 21 Dec 2026 09:46:38 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CANY+HFdQd4r1NAkvw60mM=d755_xEWmN65drt7n76e0J3WvHUQ@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/21 7:24, James Widner wrote:
> Hello,
> 
> I found two bugs in the hisi_acc VFIO migration path, fixed by one series
> of two patches.
> 
>   - Patch 1: on restore, a write is added to the stream before it is
>     checked; a failed compatibility check only makes that write fail, and
>     the data is restored anyway.
>   - Patch 2: two writes to one resume file both pass the size check before
>     migf->lock, and the second copies up to 176 bytes past vf_data.
>

Hello,

Could you please post the code changes as proper patches, in the format the
community expects — plain-text patches inline, one per email, each with a
commit message and a Signed-off-by line?

We are unable to do any analysis without the actual patch.

Thanks.
Longfang!

> The attached report explains each one, the affected paths and versions, and
> what was tested: a KASAN guest running the real function, unfixed and with
> the fixes, with controls. The attached diff is the proposed fix for review;
> it is not a DCO-signed formal patch.
> 
> I would appreciate your assessment. Please retain reporter attribution to
> me in any resulting commit.
> 
> This finding was researched and validated with substantial assistance from
> LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic, Claude
> Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission and take
> responsibility for it.
> 
> Thanks,
> -JWW
> 
> Attachments:
>   VFIO-HISILICON-RESTORE-REPORT.pdf
>   VFIO-HISILICON-RESUME-WRITE-RACE-REPORT.pdf
>   PROPOSED-FIX.diff
> 
