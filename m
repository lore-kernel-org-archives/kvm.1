Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797132581;
	b=fGM++xT2UIVTlMk0e0d0Xji6QqiL387rbg9eLdVAezpeQw6haw5XVwY23ms86vIV+NqL
	 K6QFYdAgQhcdgilwbGahdQGzCf2XtlupranldmMUM4qzKngPDPAD+uVJEE3WeLYWpUgGw
	 MBTopjewyr4Op7Plrja7ni3SUCdKRK545vWdAIKY0JYOQ5sy3nFMbzQxc8qnOmIEDl/j7
	 us+4ANTlIgz9r8KoGlKh8hyURkYUDy3Y5yD7vC5CeNpP8Vo/TJ9X1G/Ec9PvrZqioofT6
	 FCgUo0mSa+ri62QgBltw99L2q8dJg3gjWplip9TncQLhUxPm3Nh2npE2rZujd42/myg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
	b=VMjqvN0ZygchZgED2Qqcrpqf668Ww3jYK9Y4tcYhyTmDRA4v8BQ+iR1V4jric5Bo6u1O
	 A/Ldn8W47LGpQK/zM9i+zRRgNsWEGef1O+8u0XCQKZexIYPwL5s7Zhf30nKrOrqDm8WhY
	 C0mjgGuQ98/0IY8eTAU72fK0TjzW1r32gvGY8pVX+zbHLptm2vUMU2AYpGF9ATuAwR0ho
	 GCYgytomhAvyDQIH9WtjOobtqZRLIAWQCxUzDGGClQkElIiC8eZSo+l4z8j0Nj2VEiLoB
	 TsqtXGJzT9yOYhEbCG8+uS8BbDwygCiO4Pzo8HKce1ylyw7qSRBod8MYY6DjKAv3vfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5kUYAc7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1A7606A327
	for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 03:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5kUYAc7
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-677bc4704cbso2460789d50.0
        for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 19:29:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797132580; cv=none;
        d=google.com; s=arc-20260327;
        b=n1V6GA1Xjoi01q46OKrJuv5KN5rOYDsBN8bRUpOgrCbYHwlYM+PKuIeRkA1eD8eml8
         vJfDGqMhtPIJbUcDbfPTlZOIx+cCHw3tMdqrZzDZE0EAhTOq2toxVesLnYYRTicFVAQ9
         5XkcaXSmjmVJgfK2/S5NyVJHKqnDq2z+mxAs8OoEj8ZzHfvs3Y0N9TS7tOcHiHcUAA7V
         ypZz4CyHDX1bmeTEMpanOneqoTfsifXOLqg16zZZ9eZ38IHCeafkYKwIK6H5Q+8vQf5v
         l7yEl+dgbaN/VzwE0jMLy78s6xbE3mTGY8rockZQiWW3L66fZIGi8nWfT8F5N2BJhXY8
         p6rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        fh=sPkVkMdq6P18QqTB+naLxhqHT/tjwWodjGTrgLvf/kI=;
        b=drvArkcp0oW1kB2wNZsAFKlbYws0h/GY/1C3vkboGbeFGIUkcxrhESZutqvNs7LuZ2
         ANfsq8uzjPIyjb7tF5/a/n8mEoWZ+xcgPBDSy5SL2s8PBEXqQtHlWpwMYzIo146VrZK/
         9+4pIzGnkVoWsQEcZ0N+JTT5lYiMhzbQJ7Q6Mrs+uLp7G6twZju5Q7nFmX94r5PjNL17
         zB73iBDJjJXpKf6YZLOawKUe5hIy6QDmwIcmcDFFIEJeSd41XoXMkiKSR0ZDA7n36bmz
         ynUbKosSFxtLtPPCBuNu71WR0B3s4ONd0cGdTUwMF4z6M78GmhMYpcjg6dCrZrJThZ1X
         hiIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797132580; x=1797737380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        b=Q5kUYAc7n3VGXja2vyVk8nbXJDJRv/fqZ+hLXsg2syNxGGOe3JplVPOo0H+a+LwD1c
         4JvpA7KTKadQvGb0vhkGDHNeX+bhaiKnJDquy8eU/pArFJ1QJDgOSohu+9KMbKuEPtQL
         qbOpnruIqTOApWeXaiNPqw2TShzF67Oa5Cx87IlsFtqjyXCIlAp5elaXUwPb2OV2j8/i
         7IG28kagf1vTiHcHY4K9noNj7AAwhfmuEyHWlT3XKb5TOohT9QHeLmr5XdpoEFmK4kdb
         Debpnaz/IV6oIOrFATATi/xjii7zd53174mVlFhUfqnuGWI6B6T6rkpDxImY33KFq+27
         QxNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797132580; x=1797737380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        b=E1RgBVjilJz4tkVd8yuOjNlpWLTNgkBTru0AuveZfe5kdb7eNkfYxdjk46jd0bPBE2
         SFZRJIgPONNu16wns5SPfesrErS87dur0W2u02UhJ0Q520yL4sMg/Px/WaVvlv0wh6OL
         lBuBkExd23JgYAW2Va7Qea4upfFb4Ug9GqlTW4NtDKMF4tr5sD3cRttXfPESbLiF9NsW
         3HfjbcXkuaLXJcdRDqzX72iQgffcGkArdqnUZ2XbD88BKDqiYbGV9wp0xKEySB4rf1JK
         uU5YZYYUEpKibE+gQwhV0p7zakKS2z2x2r1OlGE5z3seGF6M8W4fEVK2UieHDglqTF1Y
         h2hg==
X-Forwarded-Encrypted: i=1; AL+hErFwQHxfjYsBAY60zX3m5rDGzhOnwEtMUVqHSrUoPxWPZjjB+TRHi0X1yBp9QVcUZzt1PdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSuAllxX+ulB0m4DdF329G/B9NwCRrRGIVbGYJNrkXehEiW36b
	7tZHuUv14wLW/k8ZfXnSZ8nuB3QFIlCAzadOi/8S7he8OV/lLdx8OrVYGj7EFsO/0l3CLWQSKSn
	chbjrFUhHGo+lPjxDbCz3a32wWFbenX0=
X-Gm-Gg: AZFdTZdmRPl86UtvOPVWTpLUTiCTfAH5ylUpEBV2qVtfDCE7RJuR4alGv8mNxjYDvP8
	chMiXQ0Fh44GWzcelpsnb0/4hnCjKNkaLBPrZk9dK3zXsQ2+KZ2uhkb4LjP+Q+PGLQuYi+kWF8X
	MKdKbqEgTbjWt64pjQdxYRe8asS4ja+zmdgvVUiyoqhXu6soLlAalQJyj57qFbeLX+FhwZWTiOl
	IQZVsVby/EMWPUZLIrdhchhLpJRAC0K+H0PzxPELs2M0pdHtjMIWnqCwnho4GOpOcm8wMtfUNzT
	jvQnf9DzdpBI5O+lbnOIInBCDBGlAWlBOU/0Ou36Wnxf1PBOjBKtykjuQBwtX8s5CoYuQBdWnF1
	F8vKvGW5zr3TAVAierg6c0jd19txDRKqqyAHDzOU91z/Sx6s8Gh3aB6B7Tu9J3UgGuel3o3gu1p
	fOVOCMiaXYsDLUMmyCo7oLPFIblKUaCmLMthdCcKTeevjwZ3gPP8c+WUao6f0CR9np81f2ltw2M
	9IEJ590
X-Received: by 2002:a05:690e:140e:b0:67e:58f:5736 with SMTP id
 956f58d0204a3-68067df6275mr625603d50.77.1797132579752; Sat, 12 Dec 2026
 19:29:39 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
In-Reply-To: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
From: JonathanBT <thamrinjonathan@gmail.com>
Date: Sun, 13 Dec 2026 10:29:27 +0700
X-Gm-Features: Aa3M54rMkTl15PF6tMVxN9VgASQOvot11SkvY0cBPi9xocdhoSnoJCQtMl2U6es
Message-ID: <CANdk078P_30OFkrU37_E5Jy7YO-JGzN-RMofR168cWU5smv=fg@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] vsock: account queued skbs to a memory cgroup
To: thamrinjonathan@gmail.com
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Self-NAK for 2/2: a guest can send OP_RW packets with len 0, which
still get queued on the host socket, so charging only skbs with
payload leaves them uncharged. v3 will charge by op (all OP_RW,
control packets not charged) for both patches. I'll send it after
the 24h window.

On Sun, 13 Dec 2026 at 10:06, Jonathan Bastari Thamrin via B4 Relay
<devnull+thamrinjonathan.gmail.com@kernel.org> wrote:
>
> vsock skbs built by the virtio transports and by vhost are allocated
> with GFP_KERNEL, so data queued on a socket whose reader isn't reading
> is not accounted to any memory cgroup. A socket's buffer can be raised
> to 4 GiB - 1 without privilege, so a task can hold far more memory than
> its memory.max allows.
>
> Patch 1 accounts skbs built by virtio_transport_alloc_skb() to the
> sending task's memcg. Patch 2, following Bobby's review of v1, does the
> same for the skbs vhost_vsock_alloc_skb() builds for guest to host
> traffic, which charges them to the vhost device owner, normally the
> VMM. Both only charge skbs that carry payload, so control packets
> (credit update, shutdown, reset, response) never fail because a memcg
> is full. Charging the receiving socket's memcg instead would need
> sk_memcg support in vsock, so I left that as future work.
>
> This was found with the help of Claude Code while reviewing the vsock
> buffer size and credit handling, and confirmed with a reproducer on
> v6.12.121 (KASAN build). The code is unchanged in current net.
>
> Testing on net (7da4f133091d), KASAN build (v1 of patch 1 was also
> tested on v6.12.121):
> - patch 1: the loopback reproducer is stopped by the memcg OOM killer
>   at memory.max, and memory.current follows the queued data
> - patch 2: a test program that drives /dev/vhost-vsock as the guest
>   shows the same before the patch and is stopped by the memcg OOM
>   killer at memory.max after it
> - tools/testing/vsock/vsock_test over loopback on net with both
>   patches: 44/44 (test 33 only prints a G2H transport notice), no
>   KASAN or WARN
> - checkpatch.pl --strict is clean
>
> The reproducers are available. I'm sending them to the vsock
> maintainers privately.
>
> Not covered: rx buffers the virtio guest driver posts from its refill
> worker, where there is no task to charge. Also not covered:
> virtio_transport_collapse_rx_queue() copies queued data into new skbs
> allocated with GFP_KERNEL. The uncharged part is bounded by what stays
> charged in the queue, so it is an undercount rather than a way around
> the limit. I left it for a follow-up.
>
> An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
> SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
> could break users who raise vsock buffers for throughput, so I went
> with accounting, but I can switch if you prefer the cap.
>
> Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> ---
> Changes in v2:
> - Add patch 2, accounting vhost guest to host skbs (Bobby)
> - Only charge skbs that carry payload, so control packets can't fail
>   at the memcg limit (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261211-vsock-l2-v1-1-762f8b0382=
16@gmail.com
>
> ---
> Jonathan Bastari Thamrin (2):
>       vsock/virtio: account TX skbs to the sender=E2=80=99s memcg
>       vhost/vsock: account guest TX skbs to the device owner's memcg
>
>  drivers/vhost/vsock.c                   | 7 +++++--
>  net/vmw_vsock/virtio_transport_common.c | 6 +++++-
>  2 files changed, 10 insertions(+), 3 deletions(-)
> ---
> base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
> change-id: 20261211-vsock-l2-c062f141cc3e
>
> Best regards,
> --
> Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
>
