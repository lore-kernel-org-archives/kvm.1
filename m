Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979888;
	b=05XeHnSqEYarxF16Mtxxje6k1iYVxvXZQiK2znStBfB5zW6SgUGh+yyTu0yTBdD0TTEQ
	 DyAkaW+DXKhbO1TGxcrHACyyDM+LuPC90D5O2SmXNccXe35892syIGq/X1mfy2JV+v3PD
	 pxNamzGoz2u01zoKVESUhenMUxsB9xm5MJfsuUZdXnYeFmAkd83q1mHCfgOr8mbnqtqbE
	 VBrwasCnL0RURwVieYpfdUAmHBpIfwwLmMZ4UW4bF8fOYsdGWPKVBi/Waxpm9/zAodAoG
	 hqf6V8QqbLdJF+X4CQk309o2oYJUIvpb73bPT3U2M6O5Y7Ktxj9V88HreiFe6BmfNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
	b=zmZU2sNvj409z0s0aIUC7CfnN4zNmBRKSYAC8Piv6q42u8rANd1EKnOLfYR8FZN13iV/
	 GUkTQgj54pv2gG/q+1LVgNRUA9NUEK+qPbwfjANKdPM7xVBPwfSbRIKvswl+QDrI5ode5
	 spyLjW1XzMljNwKtAgfpvc5q11VhjRVCOli/q3DeuRr0HFku8MyNrBQZZK/hp+L3/kFWG
	 AiGOOi2QZyTpMkCf7KpfBiStf9dLTnR9IUpTclJG5rvSMlON/TSGgOToefzEWJck2Dn8E
	 XhM9jEwJGiRrDRalnLoL7wR3A9YAdrlDiPY+fQ4hgWqi79I8XbybwbjGoDZLXRWFbVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6EA606A689
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 09:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6EA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso7115005e9.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 01:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979887; x=1797584687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=FJuKYGqFONjdoGawpofWUS2Nh0+u9KY11ntTD2nkISujL6RIseDlJdlKid5a1hB82x
         47OT8KnTGfNbir4zGzWSW1MGeUHzmWOOoEylA6j5rA/hZCv6jAz/c6o4O2/Wke54g1UX
         HTlBCpwcEyFabPoRjt9VFCh3LJqh7H7mXIiA3SZi87sxXqcIMaQthvsFio82Cwr7ZJDL
         CeSSff2gfpCSc/AcHw+r48Efakj5fozWylAXblpOEA+JcRWQg0rNkjOCsJPYk5gum3cZ
         bpVZfYDULuADOjYPE4GIs5znvUj+Cb0u7rB0HNUWf2lqrHutVlDz4M2qC2krzbX9VPJR
         aYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979887; x=1797584687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=PSVPAOg07H7TzC9OtmPC5Ca9lWgSLEpwnzN5OE1MxqJ9nINuAWs+TrxsnrHAXZTalR
         lVU2pmI9qypu7BKgbKhYkMo5VLZpa7XG0Lx7CTfRTPfjaYrODAstE64FZT421DOAXsw1
         VueEtzTd6XUQDMoXN38GAw8qjzJbQHmXM0acE+VzeVwQsTC8SPBok60m86wWOUPs2C15
         ppzO8Re7aaq5+TMBpes+0jzYomvrAhZIEbWDXwgkZ13/OVPqPgDEHzCu1oTjG/xDKeoL
         VJX2Lr1MxdbxdQRcCxbqqHo8npfSCcvJTm2E1e5yZ1U+7mK939b7ZCjoMu0ouVqNyKa+
         Rbgg==
X-Forwarded-Encrypted: i=1; AL+hErH/TpxVPheWe7pL8LmnPZ80OofKkRNh6RX6fd/4zyN+RLj402bkoGV1H0CKrEUg91v2BWU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QUaF+zl2xS9SheaaWecSI7MZZn/X+2yDYSVF5mIPBPfxo9L7f
	fN1iHrHNLnSYhRqRySVeAIozsrI/ekcTECq/GqsdbJ99CcFA3G17AKpn
X-Gm-Gg: AZFdTZffeTfivzixilsXvsDyQNTF8N3ZjfK4lJoigWA/bVLG8KGxkl/QokGkhbZUMai
	0uL4yToZKeJ2XYeAZ3KU5uVNxTOXalLm2wqZUBwPx1Qw/fI6QH+OHa7VjBUQQ3J2roTM2AL07NJ
	r8W+lPu7XCF/LpgWm5a2euVnqSSgTidEy9TKVzYjiY9PwzGaFjHOIhKNbqn4gDyBP1dSKPbeQcZ
	lAj0TRmbFXHPMnUycrLaq8Cnnn0c6FOvWOTnuNvheJ+K6zhihqq14yVPgw69GWKIekcZJ7WyMgp
	FDBOTewnm0tkxzXHZQPeTl7iowXai5rtwQvIgqQpLL+Ct9oUnZnN5ehRedA1eEqXuJUw5zlNw2g
	UUN1Ce5wxN8Qv+TrpYmXBJRs8KFx4d/SsZaiDq5p/YLX6O6yf1mHOY/RucxJ3SRKb8WjpbpCEY3
	zLJwaKIxsx744Npw4Ku17HMlL/6zjibYx3n+YA/PXDFffy9E+a9LSGG3/cgU6Y/qAca3puTil4Y
	zyu2rKjhtbUj/XO75kSHgA2qSi05NhzVw1PunR/toBNTcCvFD49a8s6EjP7ksBYuNKcM4//ctGy
	1tCyKIvtJ5QAlEb0WiCcSo4k3jmM8mocqxKNFNUrZ8st8FSTtLKsmT5x
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr23853975e9.15.1796979886727;
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm26129675e9.11.2026.12.11.01.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Fri, 11 Dec 2026 10:04:39 +0100
Message-ID: <20261211090439.591118-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 09:03 PM, Alexei Starovoitov wrote:
> Agree. We're not going to expose kern_sys_bpf() to the host.
>
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Thank you both and thanks for the pointer to Andrea's series. I will
take a better look into it.

I should have been clearer in the cover letter: copying events is not
the main reason for preferring a kernel-side solution, it was avoiding
the userspace modification altogether. Joel, you raised the same problem
for Android guests [1]; is it still one you would like solved?

Two questions, so there are no misunderstandings:

1. Is the objection to kern_sys_bpf() being reachable from the host,
   or to the host loading BPF programs into the guest kernel at all?
   If the former, would a narrower interface acting as an intermediary
   between kern_sys_bpf() and the host be worth discussing?

2. Or would something without BPF be more acceptable: the host
   enabling tracepoints or kprobes in the guest, ftrace-style and
   reading the trace buffers over vsock, as virtio-trace did [2], but
   without a guest agent?

Stefan: the confidential guest and lockdown check makes sense whichever
way this goes, thanks.

In any case thank you again for your feedback.

[1] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/
[2] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
