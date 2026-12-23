Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034471;
	b=2hwbeaikaP1Fn5T3QuuTPVJLGUGDXuYDvbZe0sw3xDTqQaqUoAZ004hXCBbckPgNU88v
	 koG4qXvfKHVO4Vxg+Xft5+OnankvIV5W/98LxxMLUgPTJPc86JeHRHoQn2V4Xw5zY4czc
	 +vBB6grZFueUeNkWfgiq4u23uM1zMShiJj27+MlUcnJcHWmeMpCVqqqxzZujBkHVBGigY
	 nqY9fC+qhy77aX6vDpHERW544JYXPwpo7jbaDiATCHsoNYea7oTBmQqSRqKWqY5BQw8lD
	 fmhObSh52Hbgp3Y1qMI1ExNSFUSozEpl5ioieS5Zl3DaZoLNrQV+wpGxtbyvEqmWLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kGpASZa8RAhpFO5Rh4R4huRNNYUQfG/DPaTInYZRpkg=;
	b=WsGXptRDbqueKyZ4kgKdBRaeUSCjEw5Xaby8eRiXFN7VbTr44Zo1SF6u+g4jx8qqs8yO
	 LVEoYeNvd567HytpU80hbbE1GXhKGDeWQ1k349Kdrfcw6BfuRBAuE7RGYXiYF0BLLDa5F
	 A0Nsi/wI7Xad3i2n/SO3FdHhXdN0nHVj0ytn/QhcEyQAtohbgn7XOtQh8dY8K414YYv5H
	 r6PYnU6RRe2E/DxeZkOJOY1lF3Vt0xAyh6jeDnGhRKO+N1gN9NKZvT3hddRWovhf8qMFW
	 9hUfjQ+alux2WWNlBR8jrDxdCsibGtswkx55d2h1L8NYfXbYRou1z0qPy237V6docmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h00ZXC3r;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D14606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h00ZXC3r
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so997917b3a.3
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034470; x=1798639270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGpASZa8RAhpFO5Rh4R4huRNNYUQfG/DPaTInYZRpkg=;
        b=h00ZXC3r8WfZ8HrgF58N8TWVNDxR8/V591mNBdTJQAUooNHiQHmzTaVEcoDYZGkrTk
         8SnUa5esoVBFbE9KSuBfMN5K45+V4DEVk7zlg4bk88hFMT+IaXgs2W6UWjgpYj/VlZra
         0hIxq9grKi+Gz8oA5lBurPruJ7xIEzCHwpO4Xe5b3L7zpBTM9TEfBfW7BM9JuJOde0Lv
         lnK2+xumJ7Ap1yaF39vfSBXPcgeBr+WHcFTKp0HDkB9nglzjYggJf3EraCaC/znYrB74
         7nN7h9BToh4LNJ9eQ6zUkOCaZqsKN7w/+pKWXfaN3bHp4YNC8Vdk6pDJ44HBAz6DXBBA
         8sIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034470; x=1798639270;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGpASZa8RAhpFO5Rh4R4huRNNYUQfG/DPaTInYZRpkg=;
        b=D31qItuH3dqZAD17CgY3G+2fE9CKg83IgVa9owIMAE+pVqUU3oArX5zp2RmsPJam81
         IQEhhZ3LRreoH+5/ih9CZ5Yf45h4l+sn7RLgl2/Tu6COjBh5+M+/x1+rRln+fpDfZPN/
         Y3V0R08D/a5UiIzI5C4zmaZ7I4MzVupUDbBLrbAtCdojNqbJWVtC6CjHs4MwVlzSHNAq
         CcJEq/QOE+K3ArFktjKYo3++jXMa39EhacDsU8rrKtRfBQtmstRiQy/dIHhOolFZ6bd3
         5KxF1jv5SScKWGB8RLb9phVk6GbASsUWd1xM/O5wL+HJ4cRdPv88P16UO9y+hJASRGr8
         4thg==
X-Forwarded-Encrypted: i=1; AL+hErFV4Rd2IAn81iXCQIYgwIvGlDLvn3+t13uktDE6nmJM0/vax9QKjS39Zxkh7iRtaMgMEhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNP5X3SWTf7ug2SUDg3q0QF5fCNboJFAO3AiPHffCuR5bOm0up
	SQxsty5w0/WIbhGfOxYsA8fWsMH3VOo/bxDuBt09YokvTxebr8msc3Oz
X-Gm-Gg: AZFdTZeY1YE56zM+fuM5g4c3I9YoPcEPJWY0G6Y84Kkt6xTSdfT3xFreOTk3KhVR87e
	jrbuCIhrvYQIS+hOk6Do3utDRXtYxhr4upGZsuyz/Xr+cUPJLh5d3N4XXOAOKTv7vCL4FBXtyWh
	mhemt38lowVbrYVrh/oI4e3hO7lSsa2hBB/P0G9Q3HRPKGIZkM2C3uLms8VkdVPQqF9vfODVNqJ
	VVzNXToHTxKkzewNn3efmF7TVNZQNRtm7IcECxbb5rqwnd+EKQXFEbxN+b1RA3YbfZbA609z4c1
	X+sK5wfefh4hPuLfyNyjvOuJ4gGOG7Y/togj3hTVeq1waITLLoxg/PZiTZU762DxphK4569P6QT
	TYXtcnIhN4Ky37JrQDI3bEWnHnYYtcIYilK2cmgZh7YAh2KGSoLhdtytzEbTwk5msleljY3rC2M
	Jp23j9DebdSJjkrt7PXNgwsIOeVcN8Rg2qjFAeaVWP+odA82hWzxsn0d13JCPTwcwc8t39k9muE
	jlzrwnh0uTWdn+xdpMTc5vEwV7i2tG5GsdHUKHMwqbhHibgQmy1FBPqz20KYALLoEWjElB2WU+f
	eYlLBS0NqgEnFgl76B21MgujX5vmUM23b1pq+rf+DNaHgs77J84Gd0VVL+zJLGPl7fDrhe4InV8
	2DUCMs2g=
X-Received: by 2002:a05:6a00:99e:b0:8e2:75e1:47a0 with SMTP id d2e1a72fcca58-8f274d899e4mr4334837b3a.40.1798034469603;
        Wed, 23 Dec 2026 06:01:09 -0800 (PST)
Received: from [192.168.255.10] ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm10971292b3a.13.2026.12.23.06.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:01:09 -0800 (PST)
Message-ID: <3b299b0c-ead4-4ed2-9794-b8fb15de6f1c@gmail.com>
Date: Wed, 23 Dec 2026 22:01:05 +0800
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
Subject: Re: [PATCH 1/2] KVM: arm64: Hide AArch32 ID regs for NV guests
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
References: <20261223104442.76038-1-likexu@tencent.com>
 <20261223104442.76038-2-likexu@tencent.com> <86zetw2pq6.wl-maz@kernel.org>
Content-Language: en-US
From: Like Xu <like.xu.linux@gmail.com>
In-Reply-To: <86zetw2pq6.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 7:36 PM, Marc Zyngier wrote:
> On Wed, 23 Dec 2026 10:44:41 +0000,
> Like Xu <like.xu.linux@gmail.com> wrote:
>>
>> From: Like Xu <likexu@tencent.com>
>>
>> NV guests are AArch64-only at all exception levels, so KVM advertises
>> ID_AA64PFR0_EL1.EL0 as AArch64-only even when the host supports AArch32
>> at EL0. However, AArch32 ID register visibility and reset paths still
>> follow host 32-bit EL0 support, leaving AArch32 ID registers non-zero
>> and failing the aarch32_id_regs selftest on 32-bit-EL0-capable hosts.
> 
> And you know why the test is failing? That's because the test is
> *wrong*. If you cared to look at the spec, you would have found that
> when AArch32 is not implemented, all the AArch32 ID registers are
> UNKNOWN.

UNKNOWN is not a bad thing for hardware implementers.

While people who follow the so-called KVM ISA can also create a logical 
loop.
As long as there is a clear and consistent definition here, it is 
acceptable.

https://lore.kernel.org/all/20220913094441.3957645-8-oliver.upton@linux.dev/

> 
> Therefore, *any* value is absolutely correct, and there is nothing to
> fix. Apart from deleting the test.
> 
> 	M.
> 

