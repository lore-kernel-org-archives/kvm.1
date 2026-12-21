Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822493;
	b=SDEsQNFx/3U4SqehXIVxH2IBl8GnxLmpheIAqEvvCEzjgBr9fGHcA3eCZ+monRxq9dMa
	 VIs0Wi9lQH5UeBaJwbasnGDISIqz/Hpjo0HNlNys2+OV7R1375UPm22vweiPktr2ucdCd
	 fpZ5RUMVzf4R3Jtoy890EMV/4OGmnRfok2mevlDKdXdfx3xEtjBzUqevkgiAUiz5HcXzB
	 /cwK/V4YweAEKuOkkwngdyyj6drRxuBk2EXvaEdEWRDbO8SArzJAX98QZrZ3itoWS8Pz9
	 4n46wSKUdtZwpXtZCPL7SRyVtFIZPcBzJ9B86WeO7LZaQ8pcNzX56Oxpt81UYJBjcng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BCZmVutcvGQVfSDwJumwyClre4wTaQ8CnNio1HDbxsQ=;
	b=2gF3w5kAGpbd6VFzlkvrJgIQP8OHQPncNGvFysR0UFcoGu3onWz4RRo9+OU+yeqSdXYE
	 yEgx6GxBKT99HOB3vkQMaxK4Y/DpTO5W0dLROpNdJbbqflDvFFky6twKEVOtXoLOh/acP
	 dqrw9rjojKaZP6KbYOiKZa30onCi5Ze6xIotPY9vDt89gDiWTCIR2uja2R0brjdPNq5ZY
	 RN1ZJguZakkMkdLeEmQPeb13MhqE0H8gf/1FFedlgA6+x0HXlCL/y7m5J5kXfJFexPbVv
	 lzkvpzIPdnJKcZ/LPJaQNJ0VfLnKPWnN/kHA3i0kjVdocAtymAlBbnmTVsfUA0blgmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaSThUWl;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6320606A332
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6320606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaSThUWl
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f73b7093so6578947b3.1
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822492; x=1798427292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCZmVutcvGQVfSDwJumwyClre4wTaQ8CnNio1HDbxsQ=;
        b=YaSThUWlanhR0K9ceEzbeQmeC2hv/7IKOnpIrUk1uivNt607oy/kpKuEsT8pAVngxE
         pXkN8bt4ZhP6fJaCTLBHWZU/fuHdzOlp+BoxjauJv3L+2uTZ5HFJChI9E+FOte209UBV
         IF7RAVdyB7aTwCUp7Xtitod/wy41KfaZOtbxFQe/ncDXiB1cbv+NUrAIIawlvDGJwWK/
         Vkli2w2H9aJT0X1bIlYPqPeRI9s5Y8pPP91J7yObbWep4czS5VnnWk5W3a6X8cgOs4gq
         OdOtl7lnUjaekSkZ2Lipdd3Mb2vzHgvo0NbBSdTAG4XNphMg/fOpcmq/xdpWNSq016Hz
         WS1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822492; x=1798427292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCZmVutcvGQVfSDwJumwyClre4wTaQ8CnNio1HDbxsQ=;
        b=xl1hs6ZuZTi6/NWxhUUDRku3y4SnVJ199fqeYbzB7ShDJko8g86GL7Xpjxk8izBvru
         xgUyDHhkDNl5sN6leXqCslfQAujzfDAI40txxJfA0aUhIm7ukwPNQ/MMPq9gP83rhVOP
         PTwQ1hyamsnmqx0IxonHhkTOUYiBdaEPhkUPrW8K0bsVBv4TwuwBDx6cjISwCsw0QG0z
         lPcnFMrc6qa5yL5l35OS9fGjWzZMM1EAvdJ03UuOZakX+Y8nQV0x+f//ig0EC9wxliaM
         5z9/xyPGP9ipFvgpRw8BUgsf+MxuemArfboTck2UEkg2U6oSWC//WN6Ge0OTfUeEOalg
         wlKA==
X-Forwarded-Encrypted: i=1; AL+hErFTHCytFg/T2fI3hynxX5vHm7hMn1VO+H/djC8VyxVfqxCkrfF8Vijb6DAck4HA0zLUp78=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRvRYFYDacAmL9IxgGJYGVFObE3CfNt/0EnMFh56/y64VxfrSV
	+i2Vq23RgoyDMZt0tKFG57qrkvcYu10IwYOeik90Y+uNNveH+t+xN8te
X-Gm-Gg: AZFdTZfS5NEiQf28cvuNab7dmD6yuzAAsEJoCDeSNLBazbLsX4CvpIoYJhHdyOcOk5l
	oqskXz2OjBj08p2Pa/x6qE/vwmx9T0tWjDtGwxFMdu+w7iLpv1AtbJ3y1WtPKMSKuf3tYTeSUZb
	OZjtBdwIOZPpKszRltFY6OWx0XiCriI+SZygzTJVg4Yr4RbmYDMFv3sBvbHMDOfKdjQuBzCtPkl
	76BvBHW6cIAijkEuzM+6emDLkHiTk44XH2h5KcakzNXUJbJJlTwd/JVR8ilKkLGJcDfzspzw/mg
	e41G+NCPXzgNPkE4ej8m4oFpNVdySbh/YvSW0KgGyaewyl/NcDXDk1diYyJdtsWwj3T0SEZ31lw
	310YWdcmtFfZggZC1EvahJppH7yNVb6kk9SsZxZuKHzG7iYkiJHK78Uli4VNhYwBlIpeNb8OITK
	dl4/vV4e5GpUiWqemXZwtVVRR54gnaWqBM0B3QWeiVd/vrYcGMMIhuJ02zz0bF3UNgSbmFirRqL
	9ZBeaaV7xkulIkMMXUrOknCViStJs8VQbjLoRLmRqzTDyw7zK9qD7NQMj1t2JEpFgugFfxZpejI
	f3p9M9FVun9T4QhzjyX1vTBoOVhxow1vfCC3RH4biqmEIt3xPTuxMuI36Pv53b5qDj8AAFQwLjM
	9h7XXHQ==
X-Received: by 2002:a05:690c:f92:b0:8b9:4ad:634f with SMTP id 00721157ae682-8b904ad6aabmr3016987b3.105.1797822491786;
        Sun, 20 Dec 2026 19:08:11 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm8437147b3.17.2026.12.20.19.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:10 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] virtio: Do not trust the admin command result length
Date: Mon, 21 Dec 2026 03:08:07 +0000
Message-ID: <20261221030809.2623255-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

vp_modern_avq_done() turns the used length reported by the device into
the result length of an admin command without comparing it with the
submitted buffers. The virtio VFIO migration driver then returns that
many bytes of its buffer to userspace as saved device state. A device
that reports more than it wrote, here the PF of the VF being migrated,
makes the driver return bytes the device never wrote: old page
contents on the first use of a buffer, or the previous device state
when a buffer is reused during PRE_COPY.

Patch 1 fails a command whose used length exceeds the status plus the
submitted result buffers. Patch 2 clears the migration buffer before
every DEV_PARTS_GET and rejects a result longer than the size the
driver asked for. Patch 2 is enough on its own for the code in the tree
today and is the only one with Cc: stable; patch 1 is hardening for
later users of the length. There is no build dependency between them;
the series is based on vfio next and applies unchanged to mainline
f9a8dc781b30.

A general used-length check in virtio_ring, commit 939779f5152d
("virtio_ring: validate used buffer length"), was reverted in commit
f124034faa91 ("Revert "virtio_ring: validate used buffer length"")
because legacy and other broken devices report wrong lengths. The
check here is only on the admin queue of a modern device, in the code
that goes on to use the length.

Both problems were pointed out in public on 2 September 2026 by the
Sashiko automated review bot (links in the patches).

Testing performed, QEMU guests of the base with a test device model;
unpatched / patch 1 alone / both patches:

  - 8193 bytes reported for 8192 submitted: accepted / EIO / EIO;
  - 6000 bytes for a 5000-byte state: accepted / accepted / EIO;
  - first use, old pages placed by a test helper: returned / returned /
    not returned;
  - reuse in PRE_COPY, previous result: returned / returned / not;
  - 16 bytes written and reported: accepted on all three; no hardware.

These findings were researched and validated with substantial
assistance from LLM-based tools, including Codex Daybreak, DeepSeek 4.1
Heretic, Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the
series and take responsibility for it.

James Widner (2):
  virtio-pci: Reject admin results longer than the submitted buffers
  vfio/virtio: Clear the device state buffer before each DEV_PARTS_GET

 drivers/vfio/pci/virtio/migrate.c  | 16 ++++++++++++++++
 drivers/virtio/virtio_pci_modern.c | 22 ++++++++++++++++++++--
 include/linux/virtio.h             |  1 +
 3 files changed, 37 insertions(+), 2 deletions(-)


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

