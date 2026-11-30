Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050828;
	b=RPSTQxGTzsIW/zfukUloAM/qBzeIb7+Sqov7iydSAe4JOPk1Kkd4adTUk+wvH3b8ytnD
	 kYZ0JJ5+pMMDCB5PZJCBVAwHZBUE7lqcDbcrLiqJM2lsvTD+UPbshmABItZEIgULe/wYl
	 Km+RO4a1m0hBk4TwrYyre9pdvpPG6kY3AE4lysk7YJDMQrmWV0asO7PM7dAgCLCEWkbw+
	 xK0Mo5wRADRE0DASUCx8RImWH95v3r0VzER5Ae3gk1XCpjurm5YnJtgs5/nQ2wlCmc3ni
	 lFUGE4Qr7pPv/Ke0IVsjGRDaM+ZXAmKWkThTc6D5qJcRVc+gWj8Zg4oPNHnW880y8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050828;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=TUu33+BQeMbGJTEDrEhEU3o19z9TthQLUr8Bca/QoO0=;
	b=zs3VMH0A+wvxfhiWHdiRN6821pbjh+Kxjdysqc9GWngJqzt+io5SocAbce3dS2R0fEcd
	 Dt4KTMLIgK17k3cyks3XYUN/UBzNSZx1AG9MLbs8jAE/venYla8jqtwL3ZtsrnPhDLXS4
	 IaTVMX0WtVLb1B0I+Kh7H93jWPNsxFQjSg0Xqolg70XW8moU5cRVc5oD6fEvh3vEFjs0K
	 /1ZVN8h+Bq8IkmrOBOFLB2ZGeL5dBBz8VQTj5oW3DRJx2cdvV8r/oOq0AFeVnFu3aTAws
	 cQedexwq1ZiteQSiUc0/ltPFEFmpNlb3ZEtj0VUQvIKaEovJZJ03bk0oSdy1P/uASJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phytium.com.cn;
	spf=pass smtp.mailfrom=phytium.com.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78DEA606A320
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 15:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DEA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phytium.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytium.com.cn
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwAnL5+Fjw1rxZA8Bw--.43052S2;
	Mon, 30 Nov 2026 23:00:21 +0800 (CST)
Received: from [192.168.31.147] (unknown [113.246.117.166])
	by mail (Coremail) with SMTP id AQAAf8Dwr3R0jw1rxLcBAQ--.48787S2;
	Mon, 30 Nov 2026 23:00:08 +0800 (CST)
Message-ID: <cd639264-126e-4041-a25c-36048a8f0418@phytium.com.cn>
Date: Mon, 30 Nov 2026 23:00:03 +0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 18/20] hw/arm/rock-5b: add firmware booting
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-block@nongnu.org, kvm@vger.kernel.org,
 Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, bin.meng@processmission.com
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
 <b72250e738ba553cb7a91b76824d51be44601813.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <b72250e738ba553cb7a91b76824d51be44601813.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:AQAAf8Dwr3R0jw1rxLcBAQ--.48787S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAPBWsMfUgcLAASs7
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
	4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU8nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==


On 2026/11/29 03:42, Yifan Wang wrote:
> From: Chao Liu <chao.liu@processmission.com>
>
> Load a raw U-Boot SPL image supplied with -bios at address zero and
> start it in non-secure EL2. SPL loads U-Boot proper from SPI NOR, and

Hi Yifan,

I think it should be "Non-secure" with a capital N, to match the 
spelling in Arm architecture. The same applies to the board 
documentation in patch #20.

BTW I started a CI pipeline in [1]. Although CI isn’t fully green, the 
failures look unrelated to the RK3588 changes.


Thanks,

Tao


[1] https://gitlab.com/TaoTang/qemu/-/pipelines/3129015469

