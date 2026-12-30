Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641700;
	b=pyLQu3uYwGzV1+o11W3gPtrl3f3AT9RhYSkPBipULtYkOxJxJeig6eG1SPe4MU7YGqJv
	 UaRVgilmqm5+4PWqhXx4/ix19ivR3SJpDHoZTtJ70QbslMe5cYoUqNIkGa95P/mBa4W2Z
	 aiDjBbUuyk8oO1d+XvrSCHa23POCrD7v6OtBxFrykTTbzSMXxMKhtfq+V2IqLotP6G2vj
	 irHLRz8gP490vfZ7vFmK1eQ+alsS8PmJVR7itOsnv2Rxbf9UiJatLgydvNOQiCATqnBP+
	 WvHh++xwk1p7atTdjU8/riEyyMVud0nSUAMIYceugvkoduJMKHpicqVH1uOctQcB5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641700;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Mutt-Fcc;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=yeqnrqFqJBvO5ehDk7G/FlCejglrBMIbHKfqEQExieqYja3878lHwwrGnfptFsrWIdWQ
	 xD5jfkDpGYG3k38UuvGI4ZHlUT97own+qDqbTMJ+v3ReLFfawRhPIWJqDj+7KbVvwnYcO
	 F8dB7ih3ykuP0X2+L3uZUVuux3ep0qqApwi6CB2hf6e+/7RD86esTcPzoR3KFpiZs+4vh
	 ppB4nCiwugt5yDtHVstMkDHcuMblZNJxzlZmK+civxH8trzRvQ+T2iqaJeRqWJ2riS45c
	 n1Q6OJzDgNHBAD0dNJESfn/rgSdXI2UD0ffdeulqPISGopB91Ks5DRQLy7gThf1YVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XZrIpUVE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="nTTT+Wu/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA0F606A684
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 14:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA0F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XZrIpUVE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nTTT+Wu/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798641698;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=XZrIpUVEhq+U9l98onNrR6V55ydA0ncTGSRbH+pPPFTmJbaEzD35gnlKT+swfwqyesp6ei
	dtAvX9NLinfGBIIwpToyeaIpMl2qvBH2SANEBzgXIMMTLwSRigfJJTnKfImgkKoLSYfTJF
	TUg8OMVgtSY6SRX2zyzPjPPrT2SlJrg=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-196-RgWiXRYbO6qU4MRWC3BlhQ-1; Wed, 30 Dec 2026 14:41:36 +0000
X-MC-Unique: RgWiXRYbO6qU4MRWC3BlhQ-1
X-Mimecast-MFC-AGG-ID: RgWiXRYbO6qU4MRWC3BlhQ_1798641695
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4eff9cc69d2so5367602f8f.3
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 06:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798641695; x=1799246495; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=nTTT+Wu/DkE/3XdPdI2JGa4na5n+o/l9f6jm5ZuNYOj3bN1J8xt5wyFhz4pguNYpYM
         Lx8R71Nj1NJNA4Je6pRlOmTwOomb1tL+G69uVP7ndSXRe3gSp5yvNAChUyZcIolFXgLJ
         t8atPKDxf5n32Oh0Be/0HdbvLatmKWgCtGrJhbIMk8hNtdBzobSSe4zL1TGk1HNjaCHb
         kVy8nonZi1nh/1zIDEppXluAlN0tMtir68HX7jf4trgiS+wVqtxspLWNtfqaDvnFd/cE
         6Npnqv9k9BLuhdwSD7Bt63RgMzsfgNFmHZnk4uDAvugXo7DHhIxAt1ir4Q4tWv8LWBzV
         5EZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641695; x=1799246495;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=1Ar/1rpmDRvdt8Ba4A2FxvIMIL1uwkbqD7D4Be5CTPsmrSqAWe7LSYe7sNHOT1ugOG
         NNfe/lqDkbdvRbK7DZGyVZpMQoakXVAhkOD6ddTe7Wi90fp6AAA5gIrfSAmI/neA2tVi
         E4QY/IOdBs79Y+e2NzXw1APtJlt61JN8ms934wxxY1H0cjMS8uYdgJ/BAwYMSAWeZ/Ab
         iBq0+BQVyJjkv6GQRFnom70ypGm+R3SHL5QyNpC7ewk1d3gLvRFXm7fJbYp+wKf1ojHb
         E8ERps/8px17ojDhZjEx0Ct2SWEyJCYrhIb0n7Gycmr0g3eG5qpyduGSFFdRzzePu3ue
         Wg7Q==
X-Gm-Message-State: AB4q+uHJo88kPYzCy+SJMuKMnUl8ot8VXhcnavjuEIs1ypbvuxLlGeAh
	1kl45FUL3glsAsIwTjjuQY7d1/nNkWJAr46Hspd2D63W7Z8lgTO+44TC54hCrQgxeZPs35qDfIs
	IZSdpGtHpasIBfrXIx5AFuPRrQVgbS2Tsar8viteyNp/n/4lK6IkGAA==
X-Gm-Gg: AZFdTZdPDiyEli2NklA41LuOWY/aba22R6jPhEceWx6iv/fhJwAptnjnNzWrODUnZWf
	p/AzgchP29ryAtg7N+TCMos67SSiGkGY78zUWeeQPWsNAlZs5IT+sIWT7KOsxXxRkOgy29N7h7V
	yk9+I/5wWLynRuO9wW0/3bVrIVm21x4TIQ6uxtBVGx7VHm5kuZaj73O/l2/40Nr9pabYbRXYkPB
	MF94Tncw0l34FuUQl1Qn0KRmaNWzZ30Rx2T43lMKk4BLYC7OYyyZT27BJHuPIhY07ny+F9s1Mok
	SOpi0p3TBnDwRYAxeSbaRCqCOHsfW4Loix2MzmN81LnIBC6Qq+DWSvf/uahvPJZHJWlAHiH31UA
	kiNu1kpfIW8FHaPb9dxYxCttVqdg71FYv4bNWSmQv2xkuF6/BeZ8a
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723632f8f.17.1798641694849;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723585f8f.17.1798641694248;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm50185853f8f.32.2026.12.30.06.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:41:33 -0800 (PST)
Date: Wed, 30 Dec 2026 09:41:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230094131-mutt-send-email-mst@kernel.org>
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
X-Mutt-Fcc: =sent

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 0951f79f835e75d03762da1576904f139428b098:

  virtio_blk: validate zone append sector from device (2026-12-28 05:27:12 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, memcg accounting

We now correctly account the vhost kernel memory allocations to memcg,
which is the right thing to do, but of course there's always a
small risk of some misconfigured userspace somewhere breaking.

Besides, just a bunch of small fixes all over the place.  Nothing stands
out much.

Testing a bunch more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Guikun Yang (1):
      vhost/net: initialize the whole negotiated RX vnet header

Hyokyung Kim (1):
      virtio_blk: validate zone append sector from device

Jia Jia (1):
      virtio: console: fix use-after-free after failed restore

Peng Hao (2):
      vhost-net: free the zerocopy ubufs reference when a vq is reset
      vhost-net: return the descriptors of a failed TX batch

Stjepan Poljak (1):
      virtio: Remove debugfs entries when device_add() fails

Tao Cui (1):
      vhost: account the per-device kernel allocations to memcg

Yehyeong Lee (1):
      iommu/virtio: bound the probe-property walk to the probe buffer

Yuho Choi (1):
      vhost-scsi: do not validate vrings during endpoint teardown

 drivers/block/virtio_blk.c    | 65 +++++++++++++++++++++++++++++++++----------
 drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++------
 drivers/iommu/virtio-iommu.c  | 13 +++++----
 drivers/vhost/net.c           | 35 +++++++++++++++++------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/virtio/virtio.c       |  5 ++--
 7 files changed, 151 insertions(+), 63 deletions(-)
