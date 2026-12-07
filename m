Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659289;
	b=muRyBqOxBjsdw4P0isBu24tqj5K/QxCm33YaJNBl36SrLmNb81jmz4Oa3MPEkjxA2nQZ
	 KOqcGMAgKkNF72Cc07U2hDEoHakhgsrtYtQFb9dcuSEM8shvPg/YJrCU2G15edtdEmK8N
	 npuD8saik5voxzA1p1yjmnF55cEuqwkpfIk9c57kM19GdqLusVecen2DDLFc/oD8TEmVC
	 oSp651jSQ6WuH8JYsFDxloHaKPSPTs4Kn3HTAQZUSN23y0qNRWhni3oULeLS/ctw1yPPR
	 JDbYpJ3l6tYcpZhslBUddgl0jJtSXjDGXh6dulISZZN9OE99Tvg3gvN7Sq18eg0CPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
	b=YfxTqYcgMH8HovlFDhEfUHFv7Fea8YSBDug431/NUUL3+OUo7QFQAEBij5+wm/TsQbVf
	 HLH80ONS7TbCjLkQN9FrHRyjQmibCasIUpfZkANSHzbW4Xz5rz5d6kbQWiccAxXUJeTyt
	 VonSHsb4x7hXlIRaYHltLSidBKXEhhIlxIjw7bK2QhYwegPxgO8bb+UTfA8j4Aysqi9Kz
	 dgrl8KmYjCzaQvvVl4sRaN0N9acaScQzfXx7m/LbtD/lTig7dAvTNNtburxIGouTJJfK7
	 AX7dFV+5vmg2CvwtXjgkEGqmi9p8woKW0qiTFW9oMevCee/EHgHuDYjOOAA9gEIMLJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjE3EkJ7;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64185606A324
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 16:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64185606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjE3EkJ7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso6102816eec.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 08:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659288; x=1797264088; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
        b=GjE3EkJ7oRMAYv1wIyvXHkDSELJc9nyp+PTD/tyDZviOdLal62GqPlrfsXzCAic+Mm
         sJnGYnYkm+8+KuKHeQ8VgklladHziMFTOzrX5rzdv6yRdw/YHeWs+LaOtUVHhZxFuwXA
         GMFVF3FwukzY+Eocad423Sr4CA+sT+1PYzdXteGWq7I8SjcWSEfzrRK4y4XsnsJOxUJ8
         5bpA8fLbt7ixdRqsPMNn9rLI5qELuavEnPst/etQPYZx26Kd+wpwpqtRKJbrxYTRReKm
         bK5RANhAPtKg5MLPtZgCcxmJz5v7giFeXTN40e3Syjn54Vk147lNZEaJZmDTJXxJVc9T
         mHTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659288; x=1797264088;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
        b=Wby3C1HZDcdRFqdo5PUPmy5ma16kHsVxRWtWpwqfKkygYuvdNphT54LJ8sD6Zuqk6l
         IHQjj9aYb1UFMWItQgdpDuhC0f/bJyD7TgCkqdwMlCxLAMfTtoWqF1GgI9jn7H0mJfPT
         DfvA74c9WVfQ9mmrC0l6Hzl+rf6DlXEBx9+V+6SrF08SuMZFGEzxC5r7Hbq5H57KKcNP
         EEAz5z6j2JDgKeqc1Rv3IGDrHuvceNk9Z+PBiKlwBrbLLiY0pGJL8M6K06D4lZCaOcTm
         KAEEwV+NntmgZWqy/5Bf9zAwc75dbp/PFSqyADGlZe2mhY/NBy+pZCTRaLULIHn+mjQv
         NhXA==
X-Forwarded-Encrypted: i=1; AL+hErEyYoEFgiQzQhX6RzjvQeLh8z4alC2xJSDB7Cfxz+oW3tKsweTSOVMjwKr/8MSFNJVXJJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt7mLe51ln1eXUi1OhdvOZzUYy3lwqaDWyZ7cBXGSn2FNmE9Ix
	L5UxW/t8EMP2TC4oWRufhtJ1RVhxNpl+6vT70JgXQxd0c1RB+H3ruvBnSjVbJ+tx
X-Gm-Gg: AZFdTZeBn5Nub3nTVekiskRXeodv6xZN5kOf1KDvY/I66n0EYOt2EWohKLrrXiOXDKA
	GU00DFHXruO8aVHpd/EZwKfK3PG5ZcCiBz8GAgZwrM8k98Djray+8NQKJMtYusOdRU6xL2o0gJo
	YUY/rV6Dt4IwfTpJRjp5R6TwQyydjVIrhOh4iuw60b8HFOh7xXLrMREkHH8/XYWvI6aYk3N1XaM
	Z/TuHCLR7JdoMNW81o6aT0LGhUXNz+2eMqEnr2wW+wwn5eQfHVA0Y8W3Yi/jzEqtBC+t4ab++5v
	gziLJcgpXxV+HLyehgyWrUMZukBONgGCd2vqz4iGpATqEib9zhT1QusDXIh7ymSnjFQjxQKsqDA
	9wh0qhffSSuQiJI0/J0b+UGPm5LtPgThVI3p4ZEl7uZmIp9nV1uoLP2HC8oaC51RS1E26wn4v/l
	d5Zrj3S6sVuz//aDnufb9ioi0Xn+37GaX6HBpA56HbhyQg1f1rDHCTXBUXMDhLbFyf5PVWx925d
	Wxbxls1ZgEVJgs4ABTMpB44fX3sxnN2ChZyFI288kBE7qYw/nNFr/LY1jS0gOcEDGRaq1/yvxSq
	PDHqfmDP+X5hymjupFH3k2zkqp0=
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr15389797eec.30.1796659288220;
        Mon, 07 Dec 2026 08:01:28 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm66980268eec.10.2026.12.07.08.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:01:27 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Gautam Menghani <gautam@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, atrajeev@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
Date: Mon, 07 Dec 2026 21:30:16 +0530
Message-ID: <qzftulm7.ritesh.list@gmail.com>
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Gautam Menghani <gautam@linux.ibm.com> writes:

> The tracepoints for hcall entry/exit currently dump the numeric opcode,
> which is hard to decipher.
>
>  # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>  # perf script | head -n 2
>  qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
>  qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
>
> Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
>
>  # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>  # perf script | head -n 2
>  swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
>  swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0
>
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>


Looks good to me. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

> ---
> v2:
> 1. Use a macro with stringify preprocessor directive (Shrikanth)

That made it look cleaner.

