Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334164;
	b=ruZmVhhSHW0ltTKqrIdZ7q5tIZ/9UlihXEcwcLxa86Td4XvKnN8iyJJvQajUjh195eMS
	 g+FYgd3JxeeN8LjV+jQjZKl5TrsPQKdZ0sLV8U9BejzVMh+jvZ/zcTKCB4uuUkBthTFr/
	 Zs6JRKnGGsaD9Usmnm6qwFUSNVgwELIZ3tLXPc8tsqHYATsUHfFDejfknpPKpB0Qvypqg
	 IZQoZyFFic0WSDdWsU8Wzz+1s55QFXftyi4ca8ZdiRuHB46G9hd1gpkc1jq+JCp6+Qts8
	 2/T/lINMuS859rkyiYdQNPnWMh+soeAhbkFInuiYFnlTmByjdbu+XRdxesYdGHrDU7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+k+8wQu2ZNx+HxG8y6i9deLkvRLSQ5NX9HldOxmbo18=;
	b=kvG7V5vOLHZvLcmDKn/jbr4ZuUX+0zVqC3E69MoJvAENaJBpPcO34h1Nm9EyXRLgRi31
	 il85YVNNlfSZ7n9L+GFvaSz9veEvHgMh2Gw/u8GYb+LeejdBXL/6YVrNTUZjegJH9JhTt
	 PnMfeVUN9Ti4ge7ls/zlu7GKZMG3wjun7uS0KDXTBnLaPG33r/i2GY+vo40DN4I7QHI3X
	 bQjpIPoh0h1s1I9MZ6AIUOZghjMGXfIxNb+qeEmq7aRRVsueqNg0ByWx276kYKmbULyQJ
	 t7I7WlMrOJvDnkCgEtDSV7ca52raUfL2zT9+x5I4EoKG46mxTXH1PNtXi3K69WzJnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JyBChY9H;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B637606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 11:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B637606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JyBChY9H
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so527407f8f.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 03:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334162; x=1797938962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+k+8wQu2ZNx+HxG8y6i9deLkvRLSQ5NX9HldOxmbo18=;
        b=JyBChY9HWSLNTmRwn7HiFDY8UYyR/zxgA/8BsiPsQbUPtiONCTri/GLStZRz9osmk4
         B4/AHPacBE5YN2T9n7EtvYpjE7uOdVwLqh18L7btzQPHEGglRbYcbKqhJ74b5jN3Rfsz
         Wvp0eXsj0uE9ngndaN4oYScjdk2mb6vqx9PJ1h0WU6lPQIs/vfGmOsBoDrIY6yKoxJzv
         RYshC0fRNrK0EhuAL9QB69wqlavzLyHdmZUIHDQzllQNYPw74i0uAuCiLY/PempotW/Z
         q3+XgmKQQz1lXX7yeybzSJhxmYAYeeVAEe8cUQs0h1bBckXd4PSGetIf2PC3HOU0ZTf6
         oFRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334162; x=1797938962;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+k+8wQu2ZNx+HxG8y6i9deLkvRLSQ5NX9HldOxmbo18=;
        b=Tz4ziF/DKD8yly7EXLY9ryV0MMGDDfwrlbbtzOzMvN3jkRmmqfIt1si5xfb8dgV8B2
         YLuiIqMJdydYw1nFC4p9NTfjpUrAUrdo+zNApLyTD/tFcE/fiAWRStz2r61DJYTeL1cQ
         v1k4VFkW7qi+FEmiDUmboL7c+tRrcRubpQK8ePVySBw6kTp8eciSW73GBtLthaIjRbBT
         OxH0hbH2ZQZWdDr+UFgrDljhZ8mxxUvOyMlLElK0T9EuZdupBgPs5Ix6E7uUQeDcJPL3
         eJ3KCRs+nKDpjUOXPTgReRNPMNzV+Lx/AaMfrXuXR54ExvTWjd4y7Dxp32KB5CG1NPNK
         47yQ==
X-Forwarded-Encrypted: i=1; AL+hErGGoAtJzgfXigOLT9+babM52BYA7uI/S7s8YeuiCmfjYFbfnbPKiy0WFfkrFS8VVqi6tqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsXeqdK0qspHUdgZ4xwuj8xGai0WgFZPqdR5QXpFL7in31UAxB
	P5vrA4gZuS9DlVK0uzBqh5NO1iVcrIxKXZqhiYaWyILPbGuWxJC8aZkPSyLqKIJw/ns=
X-Gm-Gg: AZFdTZensdJsBzZXgLfW8biCiBNIDcjpK8Vu+tYF7vwe2aYCwA58Cy3W4R3c8XKiJLQ
	kLXQMyOtvGuTvSGJg8vtR76bimPegGN9rIqNMZSJceCmJjvgKVFrZ5ExQzVA1Qw9bh7LhDXBS/d
	zm594DFCgDhdwPAzjg5amNBUj7XiPXDMcYu825rlTfWKzP0jKeSR0LPI1uVGXkvhn5LIzq2n7Nb
	x2UuRvfHxNH4zvljHtjQSnOXT1X0vnpSXYupvnX7tQw6vFuAuK3YOdIyIigZAWIeM4hNZDShfmb
	ZtNXK8V/eD/vKz8ETfRfyA2ooULTxzkEr6dN4mUK46Dkm0FfbIXZhtElxw1TQQ3sxlRWsc5npm8
	xNEEnWD/9FVd3RHeJWjF8CiadXlx/TN16PHH831KlHEHEDbBQ84YyjnSi0SBhMpoYdL86yXuLD5
	2yJWXMFg6Z7ZwuvNMX9YzZHnYZXiEFY4S44OuWvqwOHdXf+6RiGbxHUbtF/tIOXKFcSbTJq94yf
	bhib1S4yA31+qyfhs1z278UhSelDVDIxMlWX7eX4xc/gbK/hwaVujMb0AlD10dehQtis5c40cdp
	fXCBD9P3+TlToPfoRra3d4xXOrvvb+Om0YOFos/NZ3/2Y4n/Tg==
X-Received: by 2002:a05:6000:481a:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4e925402862mr3355708f8f.46.1797334162450;
        Tue, 15 Dec 2026 03:29:22 -0800 (PST)
Received: from draig.lan ([185.124.0.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29524asm3227577f8f.48.2026.12.15.03.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:29:21 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
	by draig.lan (Postfix) with ESMTP id 9D6FE5F819;
	Tue, 15 Dec 2026 11:29:20 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Bjoern Walk <bwalk@linux.ibm.com>
Cc: qemu-devel@nongnu.org,  Steffen Eiden <seiden@linux.ibm.com>,  Andreas
 Grapentin <gra@linux.ibm.com>,  Paolo Bonzini <pbonzini@redhat.com>,
  David Hildenbrand <david@kernel.org>,  Igor Mammedov
 <imammedo@redhat.com>,  "Michael S. Tsirkin" <mst@redhat.com>,  Richard
 Henderson <richard.henderson@linaro.org>,  David Woodhouse
 <dwmw2@infradead.org>,  Paul Durrant <paul@xen.org>,  Song Gao
 <17746591750@163.com>,  Bibo Mao <maobibo@loongson.cn>,  Xianglai Li
 <lixianglai@loongson.cn>,  Jiaxun Yang <jiaxun.yang@flygoat.com>,  Matthew
 Rosato <mjrosato@linux.ibm.com>,  Farhan Ali <alifm@linux.ibm.com>,  Eric
 Farman <farman@linux.ibm.com>,  Cornelia Huck <cohuck@redhat.com>,  Halil
 Pasic <pasic@linux.ibm.com>,  Christian Borntraeger
 <borntraeger@linux.ibm.com>,  Ilya Leoshkevich <iii@linux.ibm.com>,  Alex
 Williamson <alex@shazbot.org>,  =?utf-8?Q?C=C3=A9dric?= Le Goater
 <clg@redhat.com>,  Peter
 Maydell <peter.maydell@linaro.org>,  Marcelo Tosatti
 <mtosatti@redhat.com>,  Zhao Liu <zhao1.liu@intel.com>,  Nicholas Piggin
 <npiggin@gmail.com>,  Harsh Prateek Bora <harshpb@linux.ibm.com>,  Amit
 Machhiwal <amachhiw@linux.ibm.com>,  Chinmay Rath <rathc@linux.ibm.com>,
  Glenn Miles <milesg@linux.ibm.com>,  Palmer Dabbelt <palmer@dabbelt.com>,
  Alistair Francis <alistair.francis@wdc.com>,  Weiwei Li
 <liwei1518@gmail.com>,  Daniel Henrique Barboza
 <daniel.barboza@oss.qualcomm.com>,  Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  Chao Liu <chao.liu@processmission.com>,
  Peter Xu <peterx@redhat.com>,  Fabiano Rosas <farosas@suse.de>,  Laurent
 Vivier <lvivier@redhat.com>,  kvm@vger.kernel.org (open list:Overall KVM
 CPUs),  qemu-s390x@nongnu.org (open list:S390 PCI),  qemu-arm@nongnu.org
 (open list:ARM TCG CPUs),  qemu-ppc@nongnu.org (open list:PowerPC TCG
 CPUs),  qemu-riscv@nongnu.org (open list:RISC-V TCG CPUs)
Subject: Re: [RFC Patch 3/8] kvm: Prefer including "system/kvm.h" over
 <linux/kvm.h>
In-Reply-To: <20261109171036.3806884-4-bwalk@linux.ibm.com> (Bjoern Walk's
	message of "Mon, 9 Nov 2026 18:10:29 +0100")
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
	<20261109171036.3806884-4-bwalk@linux.ibm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 15 Dec 2026 11:29:20 +0000
Message-ID: <87ecbiixyn.fsf@draig.linaro.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Bjoern Walk <bwalk@linux.ibm.com> writes:

> "system/kvm.h" provides scaffolding around usage of KVM definitions from
> <linux/kvm.h> and can act as the central include for KVM-related definiti=
ons.
>
> Signed-off-by: Bjoern Walk <bwalk@linux.ibm.com>
<snip>

> diff --git a/backends/hostmem-memfd.c b/backends/hostmem-memfd.c
> index 46489212..9341169e 100644
> --- a/backends/hostmem-memfd.c
> +++ b/backends/hostmem-memfd.c
> @@ -20,7 +20,6 @@
>  #include "qom/object.h"
>  #include "migration/cpr.h"
>  #include "system/kvm.h"
> -#include <linux/kvm.h>
>  #include "qapi/qapi-type-infos-common.h"

I guess this clashes with e66e5d5e3504 ("hostmem: allow building without
KVM support") which was merged a week later.

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro
