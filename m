Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309335;
	b=FKgcobBnpCCWaGNIHfoxpfEIQYukFxdDzU2BmOdQCYQZX9Ac9ttlF+He91oK9y3+/FU4
	 sCxBTpaszdug9v04lldWr5bW4tvO6vgDkfCPBN7LelLiBQ0JYWiUA8vC77PMcwLk06Ij+
	 RHLeBf9N6p3FaiDyABjOFvT/2jr4A6vdQ8NRbKVNPACNBe1fFK7q1qjRW0BnnPMmTldh4
	 2xMdj0+JgdZ7UhEKYpmmre/LchLBpBJzakitS3lFhYwTzOcXrOl6/agmPaH2wwbPFV9lT
	 9QLzBrBUKGPUpoqFzWMMqqThPfj4NF8Oay6GGAKUJPxXdzooq0UNidbr/zwJY6HclDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309335;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=h+aL1ZYUGtRk6rDsb6whTaHdrCVq/iA1M9gXVmYIKi0=;
	b=CnGUpTu2Fp4L6gzdXg2YSR0PjBZHIVL/oHurKMVwGPyP9flB6c4AQpXHlS1DTuI/qP09
	 rZ3vyyLgclC6jNj1F7nHP6qIFF5E8UzQFhVL+bN4esh1/9xag9VAaAB3gP8e9ormv2Kdh
	 cf50GYUDVoX0CqPcZPVu9voO3fv83nIZ7oPrRzRLnL78SN2e/gSRbdF6kC/MsuDizL1+3
	 A0+QSwB4hIjHGrSPxqMKTbldyrNdbk/GP/K46WDVtuvLgY2G8j2JIgUTabdYbgYV1SdTF
	 92hml+y5BakdNExPF3IEPLoI+BFcgH0CTGq3KYrcCJ5OAVv4qlSat3wRinXpX57e4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=CLKYfz8G;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6A3606A32D;
	Thu,  3 Dec 2026 14:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=CLKYfz8G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796309331; x=1796568531;
	bh=h+aL1ZYUGtRk6rDsb6whTaHdrCVq/iA1M9gXVmYIKi0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CLKYfz8GktztP2qttUYkUMBTHR9NEB6+OrSLgH2wLt8Yb6qun1SntWKGcFjKAmIoc
	 ZCDsVbAucWTZgsCUfdi/gyrL72leegVd7Ms7G/RjXn+fub95VDvwsy9IFBB97BdyhH
	 55LDNRK7C7x/34dLPlPoOKzcLbVjaHmslgFgvkImj60qwpDEzKS2L+/w69o2A46rt7
	 9uC0+IZtWiKCV1dxfNARnWXZGFfDEdIWNHSSKa2f3SVjmj8WciX5g9EpxXf7vD9Mh8
	 QpRpVpV2UDUKMIwQK/4G1BKJuAHfn6HmzLuj/sHbNB9KnrkoQNm4opne2z+aB6enLS
	 N99gZNISmsBAA==
Date: Thu, 03 Dec 2026 14:48:46 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
From: fadouse <fadouse@pm.me>
Cc: Jason Wang <jasowangio@gmail.com>, =?utf-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, Linfeng Sun <linfeng.sun.dev@gmail.com>, Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <nVad1Cchnch0RBDedyBSymZORD7WZRtLWYunjKzQmBl4qtPeQ93nkF9TNgSPpYKiVO9Y04t5Y8tDOuWfhv8TQxT1ZsrrhQJuTfVtU5uWCRM=@pm.me>
In-Reply-To: <20261203035348-mutt-send-email-mst@kernel.org>
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me> <20261203035348-mutt-send-email-mst@kernel.org>
Feedback-ID: 173252840:user:proton
X-Pm-Message-ID: 359a3d07f8f86210d6613d550a1b8cb4d61b8ebb
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------2ab178c9f4ba19373ae9811412fa71337c09e751e32a917789e6c7ee2d354612"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------2ab178c9f4ba19373ae9811412fa71337c09e751e32a917789e6c7ee2d354612
Content-Type: multipart/mixed;boundary=---------------------d6b62a5246311e488d7114c5dc33034a

-----------------------d6b62a5246311e488d7114c5dc33034a
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Thu, Dec 03, 2026 at 03:55:20AM -0500, Michael S. Tsirkin wrote:
> vhost: reject used ring batches larger than the ring
>
> is in stable now, and seems to be the most comprehensive way to address
> this class of issues.
>
> Could you pls confirm it addresses this problem?

Yes, confirmed. I tested 700737df3b82 against the RX reproducer: the
oversized batch is now rejected (VHOST_SET_VRING_ERR signaled,
used->idx =3D 0) and log_base[1] stays 0x00, while a legal wrapping batch
of size vq->num still works normally.

Thanks for the fix and the Reported-by!

Best regards,
YanXin Li
-----------------------d6b62a5246311e488d7114c5dc33034a
Content-Type: application/pgp-keys; filename="publickey - fadouse@pm.me - 0x99485AA3.asc"; name="publickey - fadouse@pm.me - 0x99485AA3.asc"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - fadouse@pm.me - 0x99485AA3.asc"; name="publickey - fadouse@pm.me - 0x99485AA3.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCgp4ak1FYVV1T01SWUpLd1lCQkFI
YVJ3OEJBUWRBdG5ZbFN6SFRMSEEySXp1TkUxQXk4SnJLVUN4NmhQKy8KdGM0TERYQ25yZXpOSFda
aFpHOTFjMlZBY0cwdWJXVWdQR1poWkc5MWMyVkFjRzB1YldVK3dzQVJCQk1XCkNnQ0RCWUpwUzQ0
eEF3c0pCd2tRdVoxZ3QrWG0yWFJGRkFBQUFBQUFIQUFnYzJGc2RFQnViM1JoZEdsdgpibk11YjNC
bGJuQm5jR3B6TG05eVp6bTBCcDNlRVhSV2tuSWdDbFd3dmR4Wm1vMVhuVmI2RmthalhUVk0KMUIv
akF4VUtDQVFXQUFJQkFoa0JBcHNEQWg0QkZpRUVtVWhhbzNaL0FuQkk0TEJZdVoxZ3QrWG0yWFFB
CkFMcTJBUUQ3OEs2cGVkU1gzbGROeXFkM09IMXVNak8zdjdMWU1oTytsN2NuU0xXckVBRCtPQ1Nx
MTFTZQphS29ic1ZHckxlalRNc21Nc1BCOGpueGZpZDNoQ04rcGV3VE9PQVJwUzQ0eEVnb3JCZ0VF
QVpkVkFRVUIKQVFkQXdYZHpWSXFFSC94OEhaalIvUE90MkFpRmJFbTZZcVhYMmoydjJpS0RzUU1E
QVFnSHdyNEVHQllLCkFIQUZnbWxMampFSkVMbWRZTGZsNXRsMFJSUUFBQUFBQUJ3QUlITmhiSFJB
Ym05MFlYUnBiMjV6TG05dwpaVzV3WjNCcWN5NXZjbWRkS05RWURGV2NFVmQzeE9IZVFwNnN5bjc5
TkZwTnFrSHoraXpwSUxCblVnS2IKREJZaEJKbElXcU4yZndKd1NPQ3dXTG1kWUxmbDV0bDBBQUR6
UWdEL2NJSjA4OUprbm9nVHM2dnZRWitKCjNMUklEYUk5K1FtK1Q1cU9tTms0eVhFQkFMUElsSkNT
OGFoNWRCWVphOUwrSHFqYkRtZVNnRG81OHVTeAoraVd3KzZVTAo9TXVzVAotLS0tLUVORCBQR1Ag
UFVCTElDIEtFWSBCTE9DSy0tLS0tCg==
-----------------------d6b62a5246311e488d7114c5dc33034a--

--------2ab178c9f4ba19373ae9811412fa71337c09e751e32a917789e6c7ee2d354612
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsRgT4JELmdYLfl5tl0RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmejDVQgQV/8mS/HB2B0rgDYdgPm5YFAZo6qXm0y
G+k7OhYhBJlIWqN2fwJwSOCwWLmdYLfl5tl0AADX5wEAktXd4USGyuSVHYqd
HeumHl5vC+2pYK+DOIyBM0th5lIA/jCo/ZIuDtc9d7DFy5yRT4+kN//mYmun
p1qkXZmW7BQH
=J9To
-----END PGP SIGNATURE-----


--------2ab178c9f4ba19373ae9811412fa71337c09e751e32a917789e6c7ee2d354612--

