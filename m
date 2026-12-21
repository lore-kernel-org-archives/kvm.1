Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871975;
	b=dacFyQIDK+/misAdpQf8XnsSFTc6ZfV++tQ/NcG4FnIwRvfI1RClR8B/BP5ujuAKtvLv
	 ovTxMv8KQTUn3ImKsu7UGpDqHxC32v6CZ9s0OyOwfqfDx4yNWrfg6AUI0pgaEIEybwqQs
	 Gpn5/8IqqURWf138bXhJ85EgnkUqsXL0F+YEWqdehf8dXCW7mZQ+SS7wRXKOxJseJDvhi
	 GA6954U+W0WbGTnh67OSRuqLmmX/CtgQMkh4L5y8WfgCdYTbLfGqM5uc7mkkDiAVxJT/e
	 kAtLvJuDwFraNyBLRXuCJs+WP9bEvB4K7k/xwmfym5s5t+pZPN8scgKuwUBkseX3bxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
	b=IZ7Lpcv7lflA/Al2IFRuEAbj/hqox3gUDUvn1zkVaa0BDf+pBjew1kCIQs9/y1yRz+lI
	 olx1VM4NU9qsMQ+EDelL4GQA9CYu7DjExB4wuPjW2EyJuhbPG9dc2wcTuG0t149cceTFQ
	 vWczhvQLcjPB7aks2H0bH6AWt/PfHiv3reJkVftQsVejzcHGsGXd4QR27XdKGPD82GDZ8
	 nXveS4D+SF2iH7qAGlxfF8S/ejT4Vg9Lt1+D1HEJ/cGQcxHNfHzQvjsP3PBHqrFyalWf3
	 bIydhcaQyM1msNAoMItWrnsRpmrwDiP9CkJI7Ccm73XjeQk4qIjPWa30xMpNpg1ko4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I21Kd51s;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6518E606A333
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 16:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6518E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I21Kd51s
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so31939405e9.0
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871974; x=1798476774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
        b=I21Kd51saEHJyac1AXKc9YG9EWtM6vpSLTIRSpn7Yyk9MLHu/vRmywGYN/SHBno7Ll
         wS5bnN2zUGw+JzvtJAl858SrnZYpxunEntmmn5bm4P12VJPgfQBsogOhOLFixApagMl+
         5FtFnInsIQ+Zd0AgDWuRbbFqGk9Hl29Lwnv7DgkBzpg4w2dPNHdvimpVp87aHCTCIDrs
         ofuFFLVNsuGUCLM0geBtb3P5EXSlLlbQpFeviJ8PPvS2EGngppOzBN7ayV6u+d4oZ+7A
         cZJ9KT2ouUQru/pi/gzPob9gWxPybdv1FYCn+49JY4VszIjE6ZB3WXfvsPPP4yWKtYVw
         FcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871974; x=1798476774;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
        b=a113ADPOXrswwqC2kSrb6GhHVjnaCQ/DAnR6kMIjLcr9WAjpaJ9TuOzssoyBdmhZ8y
         IrrjkXGZ2O03+gL8HA7bFynQl1fw/8GBY1fUws1G9CpNRiFGNBQr853SLWULWEFaIS3u
         hEcJQqkNRLLNIlNn09JuitG930cqAlu7pIs1wsIEns9KMZ35mpYor515Luc1wC4cVBPj
         pEozaSmLR4Fnk/y4EWEWU1sEomJG2ShuHrNe6GcEdeJR3wl293YEF1NHUVotEXfq7moL
         fy1pY3PsSikhofdx1iHE7ggg8JnZ1qL0Z6q1CmOTVuZnT9nwiS3MxcNMi9Q/KovpCEdT
         6QzA==
X-Forwarded-Encrypted: i=1; AL+hErHUmsK1wCbZUw44ODnOx+f3Y9h1nxdpwnbpVR5zeg8btHt1kpR48KTcLZSprh1qkdrUg0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa8brkjm1/lfsMlaDmNRQPt27neNyrghWqpY5kLfYB0JC3LX2R
	F2fx2f3oaUli8icI8SAiVzE3VI+Mg1Tp9lqxn8WI5c/lgCkwEZcPwXhy
X-Gm-Gg: AZFdTZeUOmt20XJJuqqcsZvvkE03EE+TmTurClTxzR823cahwyiZroy/lO3gTpf0eHe
	OMVG25YVc/0yZDLqu0AmxI/mYZSBQNiRN/I7okNbHgcVb9jdoKWYWkFVTzZhca7OlDYgik5jbNl
	9WIjbnfFh4tRYtFjKYd4lWbPwQAq72Xl62Aay/e1aotUQt2xTQHs+erHWCVlLFc2DrXehTiA/qk
	qLaPq4nPzkbhGuM5QFX91ov8qGunKiUNUyOo1Kx8KxxD90YhqtF2NqlNSEBc2EVZQfXRYeDJsa3
	JWiP6u+qtJnfUYmJHgSUCfwpGFrLEJQUtTJe1oSA4mXdXnu4eJDrhH8aLyx5mZ+jpz/IDdhicJA
	jzCeHxJ0pLwfDQ3+nxlmhhaK5f8Vn4DCNzczrkGMUD2xpesAz/DFzR/Dd9xljUgjMxT12BdcnsZ
	aPF78LrbGyICw3cRyq+/C7oPoerVnMiz2VEFTBFdwmA0yOKPZruFk+i8HWNLU5jOaEKiBPA3Nco
	TxaxKK85rdd/0ZuoPUURlK9RisYVEHPQCKw/3cdD4OQLe6hQxlafNgtg7akD/VobLZpvOxObr4B
	79ZIaijV5bZNeWIgK236K8pLvI5Wfo+3AWt+QOGwIRoyWGvvunPknNJDrA==
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr88504905e9.20.1797871973496;
        Mon, 21 Dec 2026 08:52:53 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:cdc2:dbc6:14fd:11e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcd7c8fabsm4984495e9.2.2026.12.21.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:52:53 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Andrew Stellman <astellman@stellman-greene.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost: limit indirect descriptors walked per chain
Date: Mon, 21 Dec 2026 17:52:45 +0100
Message-ID: <20261221165247.429163-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211142516.94046-1-bugs@stellman-greene.com>
References: <20261211142516.94046-1-bugs@stellman-greene.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Andrew,=0D
=0D
On Fri, Dec 11, 2026 at 09:25:16AM -0500, Andrew Stellman wrote:=0D
> vhost_get_vq_desc_n() follows NEXT on a descriptor that also has=0D
> VRING_DESC_F_INDIRECT set, and get_indirect() applies its 65536-entry=0D
> limit to each table separately.=0D
=0D
I traced through this and can confirm the bypass Sashiko identified.=0D
Basically, the fix was in the right direction, but it's not sufficient.=0D
The problem is not in the sheer amount of indirect descriptors but in=0D
the fact that main descriptor table can lie about the size of the=0D
indirect descriptor table.=0D
=0D
So for example, we can agree that 32768 INDIRECT|NEXT descriptors in the=0D
main descriptor table with a single entry in the indirect descriptor=0D
table would pass your check. But the DoS problem is still hiding as=0D
each of these can say that the len of the indirect descriptor table is=0D
1MiB... So you can have:=0D
=0D
   main desc table                        indirect desc table=0D
------------------------------------------------------------=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
...=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
=0D
The translation overhead in translate_desc is what counts here: the=0D
guest can allocate all of this, but the translation of 32768 * 1024^2=0D
bytes (32 GiB total, ~33.5M interval-tree lookups at 1024 per table)=0D
is what takes time.=0D
=0D
> VIRTIO 1.3 2.7.5.3.1 forbids setting INDIRECT and NEXT together,=0D
> so a conforming chain has one table.=0D
=0D
If you follow the virtio spec, as Linux virtio drivers do, you cannot=0D
have this kind of table at all, you cannot have INDIRECT|NEXT chained.=0D
In other words, you can have something like:=0D
=0D
   main desc table                        indirect desc table=0D
------------------------------------------------------------=0D
len =3D 1024 * 1024 NEXT=0D
len =3D 1024 * 1024 NEXT=0D
...=0D
len =3D 1024 * 1024 INDIRECT ->        one entry (16 bytes, all zeros)=0D
=0D
However, the entries with NEXT flag have one common budget for len=0D
(you can see this in vhost_get_vq_desc_n() in drivers/vhost/vhost.c),=0D
but the indirect one has a separate budget. In this case it would be=0D
short-circuited and one indirect table even with false len doesn't add=0D
much overhead.=0D
=0D
So, in my opinion, forbidding NEXT|INDIRECT should solve your problem.=0D
=0D
Another approach would be to do a similar thing as with len in main=0D
descriptor table, have a common budget (not count individual entries,=0D
but their cumulative len), but I think it's really not necessary if we=0D
follow virtio spec.=0D
=0D
Regards,=0D
Stjepan=0D
