Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060433;
	b=FOsLi3uEo3mKGb+ggztrhLBvrEm6HkepPDc4av0xAgJXEyFRLwjsVauVRrkK7U/hg8CZ
	 7+owGQcOV9CGJYV+YHGamXXWFxPClXlc+dWzSK8TVeSEDxKFc04yXSIrXgyDYrexawf1t
	 U2oWpxn05c8biQLvbUCqc97zJKYHuygDNkVbFFjbxkMQ9Oc9TtSxcgfyesnfmNa2dNWZZ
	 2zGroMFEt72do73WnetLk8EZjFoZ74C96xm6kJtxHBxPas8OURck8blyQjcJ5fmNcvJBo
	 lgfFVuSAN6UAVANQ3QrKI5UJMmaCsLp53vTN+aoFLWczXIahT0mlQimW7WBbYE14+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
	b=MvRWqFtIF/pNYXe3v85z7ftvKsXplIQEozik3T9DiGRaYGdQAdXQN2te3qekV+qKDnut
	 AWSQ7owsab9gU6g7/eJMowi6RB88WSAUDJRR3qzpxHZr5fkX6JeLbTMge6+cls4n/CveO
	 yPn6GRiziUDaKKvVOW5ScdRTct0aVcASgh7TCvk7Fk5rlfkYJTwK0X3n+laeWE9zPLuJz
	 h+6x1KsVS0j0e3X00uehLTU0NyvoDC0ewV7mcxpFTEmj/JDYWJR63dEP0/1yG6i9EvYoR
	 +tLzqxI2EtTIHN4zRBjcHVG4Q0IF8AbXUWp4/B2n/ruswSj5fyW57YBt8duICafmqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Syie7fdZ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BA6606A320
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 17:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BA6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Syie7fdZ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so102545685e9.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 09:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796060431; x=1796665231; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=Syie7fdZs2DAGj0nqhx4DJJTCQzhFkUlHTZuXy8fy6XiDtX3H/J1ETFz2iZHOdWQ14
         KcVIalbpAUT1w8sWZI5JkHWV7ulUC4oRsjPBuz+ojQTNEl9KI6PsMnh7FlD2E+LiHG+a
         NqInz3WBUzlsxtctY6+fIlnUOc3PTcQ3p5RgSigbDHIj8Xwls67F+YycGsSK75JaENny
         TzOO2wA7/6n3ytf5x1k+ZgLXnTrk7ZRmWGn7PxMUwJEWBAGS9nO43cHJhwxOfAOQ1DqY
         LTIDDa81B2zXc6RHbB5Syud+8zEDHX4u4STS0U/T75OF0aszmANtPjjZzb9EceAP1PTM
         uXAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060431; x=1796665231;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=VS6rmveqwPPibW2Hmpr9ZomQLnIcuVOJ5sxKawqa9mhqo68RzioYEOJzJQdvwgRhde
         /2pggPICnw+jlx5pI7ykEZlywoFPN3xSUykl2CO3AM8XytJDtxyKyHn5Xawsxdvt3r4w
         DnbTX/rlqhWqZi6POql4weo/fQ/hPptO+tGig/c9Rjk2DNm3HyBcmfpimGwEeQ1y5ttf
         2PYVdrqwFP79dg5KKKoBQaV3R4vU6DXv2tCCZx6eXZY0GaK+vMeSwY/8NYYyWe2tirii
         ltJq6t+MkygibzhAOR2qTNi97VEI7jS+H0sbhZJ/EZWznknZG2xatvdydwnLnX6Lp1Du
         ftlA==
X-Forwarded-Encrypted: i=1; AL+hErH1FP5mmoCIlgnBFFz6HLUyT5iy5H82W8+yQZka5U/QHMovMoBGFiPDAAPrL3ilfAS7aeU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K8POR+Dj9V5RSwdCaIQRNRUQpGpY9gVDhRAN21LJLrqa3CbRM
	7W+rL6uF4xF2/d/yeN8SoSwKTy6+dT+ypkAhkacoZffwbUtzomNNFLr02baCtZpuER8=
X-Gm-Gg: AZFdTZfZYvPZXg5QCoV8x5Xb/HYv6i9jeQEuyAOCNy9wakU3tb0DhJDZrJe6R/XHiQF
	PJdEonqdfHUCH1N08SyYgdK4ZCeXi6+kbWEgJbggnalt/hMzTRRbcBqA230jSOTwjp1HPtvLaok
	wCXaSAyxOFKJfcLU0UPj62xDq0ykMoeeSTjdqBHlJEftpy7TH84PPFhYRz34X7FnfkROwqv4pJ+
	4Cm+mIWNhiaaWqJMCvcwprbIZNjnZFOsu7sYQJIbpIGW8x7ic2rpeC+wnDCpNji+1jq0U/D1YTF
	zNXPm0RxS6oDyCSP5SD/nzMFYz5JRUGQuhuzK8UaxXDoNono6bAfIvyo30EnS2C8ZqQscC6MdJu
	ytM0y7uKdBbW7FBa0ekk8YtAPtAOfy0xeJUkI9bGEvBoKkURDJWkjhicYc2uab5g1PXh/lJ7MgS
	NZ/781MlgCBEDzJW88tOBcwrtc9U7Nd6jeMqYWCY+WeU1Ymj7ZS7CDvKx5Mk2fSDja2umFr3Jfu
	5wahBttKqB2n/BEsR/CjBvLEl290dyPnL78v++gO+MXqHG/Ulu+aA0vwq1BKJlnk53h4ZS+b7qQ
	vgvabpGZdJCmZxuFfIPqsyatShFdcWXS7rWTwJAUqDZ9MOO3dZBqVs88RtAV/1I8ev3IWuDe3LN
	8TO5SNfAOirMApe92
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr686724355e9.24.1796060431046;
        Mon, 30 Nov 2026 09:40:31 -0800 (PST)
Received: from localhost (p200300f65f125a08442a8896ffafbf0f.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:442a:8896:ffaf:bf0f])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884b39b6sm879800775e9.12.2026.11.30.09.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:30 -0800 (PST)
Date: Mon, 30 Nov 2026 18:40:29 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, 
	virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it, 
	gubin@cmss.chinamobile.com, jasowangio@gmail.com, jhubbard@nvidia.com, 
	karthiproffesional@gmail.com, michael.christie@oracle.com, oss.patchbox@gmail.com, 
	sashiko-bot@kernel.org, shakeel.butt@linux.dev, shunsheng1218@gmail.com, 
	stjepan.poljak@gmail.com, syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com, 
	virtualization@lists.linux.dev, yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com, 
	zhaoguohan@kylinos.cn
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <aw20CBoztBUHo2O-@monoceros>
References: <20261130105008-mutt-send-email-mst@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vh3zhuhpbt7durcn"
Content-Disposition: inline
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>


--vh3zhuhpbt7durcn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 10:50:08AM -0500, Michael S. Tsirkin wrote:
> Sadly, a bunch of issues still left. Working on testing and merging.
> Notably vduse is still borken, and v3 of a fix just landed in my
> inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> [...]
> Uwe Kleine-K=F6nig (The Capable Hub) (1):
>       virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

While I appreciate that my patch goes in, I'd expected it to be merge
window material and not go in this late in the stabilization phase. So
if you respin before Linus pulls for further fixes, feel free to drop my
patch. (But then please schedule it for the next merge window :-)

Best regards
Uwe

--vh3zhuhpbt7durcn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNtQoACgkQj4D7WH0S
/k5uTAf9HLjTl73tvN0lzsqLISGnk7gOT/o5x9xJczJE/xJWJRYuRv8kKFnoFugT
NMypzr6czofUotzCmIQaICxLCmJpErb5/z+9w0QJ4Debrtbjl055YsiiJzxRGgcB
AdFBboTuGCPI78a8YJp59vi38fwGaXt2DKaGj09H5E04jMjIQl/DbE3mycgehMJt
zibhxtHgksEFJ55l4jbHhtSgoT3FoNukikJu4qn+uC2vruhv5pUg1AICO7wEzNIq
y65j9kF+n5qI1o/Nm4sKbxmpl3OYERD5hthM2+tRv42YaqMGLFYY6ty3DVxXHcQQ
HmdwU2oUM9lEkiN4Sef96k6W01p73A==
=aFay
-----END PGP SIGNATURE-----

--vh3zhuhpbt7durcn--
