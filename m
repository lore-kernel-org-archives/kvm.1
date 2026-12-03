Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.248.84.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287133;
	b=nVg14yvNGNy+xTAfmEhdnbfz8a5PeZ/JhXT/r6/AAj0WI/i+JwsVyqGXiQqcyPMikDhq
	 J1bpZ1jik7WoSVrp6xlhuwgaprCCeVvC+Ka8gqRDH6cz30A4vK0xoI+puq79+RqhDRm2t
	 9/8qqye/1hzqQb/ftMTbRrhXa/Zhr9VETBRHVaUEGtxke4NibBE7nHgnapHtOwP48L4Jq
	 KRnM1MjvloHsZw54xq5SnYVVkS7WHjeJ9ZSNdpnFiWf99D4fByW6RrZWlq/DwinTuX0dB
	 DefOKvkr8vDzDjaHIx8F7twARez82iOPN2frdADAj7pBJ9S0M9YGw6JeY4DeUI+H+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287133;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=H5nf/hXbuwrHNjgzlDybFMXVrXeI6FI54PozausEKwI=;
	b=rmsY6PCa5JK3MjKNLjQt1bqzEA5rFHbRdBuuTsd85/CjjZ9YJt2Ei7TwFf0fG1LWcu3J
	 muKIIS9JbwWGPv1Ry5hkKNvfwxKnHQ4cQ0Nv+Zm6b/ULTkhj1Urnt60qlzVWXr2AOng8z
	 f6beNYoN4RWsmp4xC1kwnWpofXC3T/uIuvCmLth1uLer6Xa2kp+h1JSG30cb1sVoLEGXW
	 xUHcHEyggH7VEOmJbf3/cm9+VxE294Vh1V86JhrLgwd3fKPYP7jnNwB+rFVU1/EPYv0FW
	 MFKFe1tg3Jt6gdojjgubAldf0bckD63udhi6s2H5xkbYrfg2C3pySXNrNc92rzUGesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tls.msk.ru;
	spf=pass smtp.mailfrom=tls.msk.ru;
	dkim=pass header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=lRhtwfOg;
	arc=none smtp.remote-ip=212.248.84.144
Received: from isrv.corpit.ru (isrv.corpit.ru [212.248.84.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4795C606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 08:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4795C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tls.msk.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tls.msk.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=lRhtwfOg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
	t=1796287129; bh=XlyuUAdU+VzVa0Z3yRryFSIo1ds2gLzUgxNNfaklRPc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lRhtwfOgy3hxQDhU2943ghOyYL4EFQ0jWE4a4m60IpgorDd1tcm94pvGdclLKj2Lj
	 3UMZShWTyywdkNfJf7hmd1ygAn3gQ6Vaz1ts+V21XDVzDFsbQQmFWBuaBYJSTSlTMx
	 ul4m/J4ZTXHj9ILPuNCi0bhi5rEi3hEJg303fBN7Mu2CaWeSZAcS4cfxX7eqoaLzoa
	 mftjePm9X4374H/S6Gdvhurcri6FA7vrUemp2gRsd58LehVE7XbTr4yRaTrjtKHdA1
	 bcw97gHDWgDPL1WOf3uwq/hw96imscsRoeISOm/ZDkzfBqyjoxX+scmW149PK5cAm+
	 0rT5uIBa0u3OA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
	by isrv.corpit.ru (Postfix) with ESMTP id 773401EC4A8;
	Thu, 03 Dec 2026 11:38:49 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
	by tsrv.corpit.ru (Postfix) with ESMTP id 25BA246EAF4;
	Thu, 03 Dec 2026 11:38:49 +0300 (MSK)
Message-ID: <f1fd888b-63e2-482c-bb3a-afe01aa2466c@tls.msk.ru>
Date: Thu, 3 Dec 2026 11:38:49 +0300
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
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
 Feifan Qian <bea1e@proton.me>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
 <dacba9ce-4692-4393-9414-ae8f5f8b204e@tls.msk.ru>
 <948daf87c6bf1373ccbd7a6f93fe4f035c33806a.camel@infradead.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <948daf87c6bf1373ccbd7a6f93fe4f035c33806a.camel@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 03:19, David Woodhouse wrote:
> On Thu, 2026-12-03 at 00:47 +0300, Michael Tokarev wrote:
..
>> The rest seems to be something which should be in current stable series.
..
> The other three of the ones you mentioned are fixing real bugs.

How about the rest of this pull request, am I right all other changes
should go to the stable series?  So it becomes - *all* changes except
of this single 'Hold port_lock'.

Thanks!

/mjt
