Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124458;
	b=KgGVYNy2vLllXYiic2mDIczDD3ZPeeXTXJgECvD6u5w7Ru41nYNtDDcO28t2KAw3r/CD
	 2SSDUQQ8If7Mzaz6KRBu7XvzyLZg8x5kbGG/SmfoGD4ea7D5cpaPM0bncVLB5Ee/JCD8G
	 kWgzhQaDCjEn361LzAmMKLquE2PLR3x5trl+OnfnQQC/+M+PN6Sue889cRmVgtSj4Wl3W
	 wn+mR7a+HhyksUhN890QbBPm9vBuxqd7LV2kMJbvL5ju/GM03V2mIeyU2hMTVwUNQH9rP
	 Mgmq4SYDBQfkc3EDLyo4baKSYyYWotDHyvKG5VVFAqJGnTshrEILhWRObUYCkH77XlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zSJCuUhCPgopFZ5r3NQ7/iH8/w/H6ngLzTHTVGXKlXI=;
	b=3xRrXtmtvSygPdCsvhKpDlv4cpy5UQa7nL0AFWYmUXSkxQ5eccb47mTAZVpyT6dhsDDR
	 mo6wyEzZX0N7U8KGcR1s7NfPb72lE6wPXuaoNJiVrGr0w99J2hJsTP0790HucX8J2JsHL
	 /w6d25kPtsILxxx5ZHK2we+zYxSVCPV+5zlKsILPvPub+J3qkC5yAw+n+EzW3izNgPKsW
	 Cu5QUDR0SxD+2poDfOLmppRBHeYrLIJpWTVQLc5zQsQfTp8upo7spz9Vj/seGHPg+7Aaz
	 Qqz0v/uohUpYrexLqjpytdsiSezuQz7U8rqM34jE+P0xit7w7OlzZhgby4feLCMOWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VP4MNXYp;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E5B606A32E
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 11:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E5B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VP4MNXYp
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so2944978a91.3
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 03:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124457; x=1796729257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zSJCuUhCPgopFZ5r3NQ7/iH8/w/H6ngLzTHTVGXKlXI=;
        b=VP4MNXYpRaRID7KGTxLojVXeuerwK8NEzolEuWvSlm9GbIfJ11Qgd3WO3Av1fzPvoQ
         BshmIvRCjI9EKwIytjpNSU5eHP57GABtQM1NqJZTxC+ue0jVbCzSdDtFBbHPR41bMRbt
         QTHagK3zff2sQetMUiaahXfdEDv+eXn5IToH5nYiqrulIxEC22pRELoKnBW2gEVuyye+
         GJ2Hcb7xYOsGvTZW+HrFysZfx9REB1YhuZW2JIoGXY/QvbXWJbsEKUZHDN/44uFhxHKI
         M3TFVM01WeyaevbC0AhYoUTKM8xRLKAJlv3H4qFhWRUcrT9y0TPo+tFvaO4dolbOse2Y
         dWpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124457; x=1796729257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSJCuUhCPgopFZ5r3NQ7/iH8/w/H6ngLzTHTVGXKlXI=;
        b=idb9wo0MLZtaxPxEfzKOkXOw+0KOIwPbWpDqOJTxt8nixH7Hr8fD5tSGu3avP/AGCH
         A2pduIFKxhRX8DMXHq5lT5wRc1mnO+LdexoRskCg8R7vw2pLd8vSqKLZDu+JMRdXpAxK
         aUNyIAzDD/iBstkoS/GL9cuQ+UHyeq9bz3rf81b3gUysMnuS6QX0sYM3gZK8jknxCZgx
         K4qq6R96/vSxTfvWugD/vYdmpDSZn6yhWn8rD4xmtVEPsFk3t4b2CnrGHiqIQcvJN1Cu
         pw3Ss3binEwPnGUszx2B2xkkRloR8wZcNBqT5ZAjbS8YaO3PHvMyesbLBT6viMLvdkzA
         NcRw==
X-Gm-Message-State: APuU4Z/4OcM9EXkwxMhtDaU8vsI4xDIA+8cx/uUzOEC2pM+t6xTkqrl9
	BN3xSwtyVsoF7RIYmE2xcvFugf3FJ+xdLpyc6gAMs13v7xpx3MHCi1pS
X-Gm-Gg: AZFdTZcndjxIV0ZREK8nPh/dhxcQlTyoFskPgbO5Flg7zTggEGy1rFpr6ZBNPig27lP
	jSO+QH6nZQBCa0ITcFuDzaREGrjsZQz1QOUBolh5BFLRubRdko9htUN4bq6sQsLF6FoUakx7qyg
	clraNgL4a7hqp3Z12U6yQly0gBjuEgegve+GzF2eV/f8cVQLFkIoLnEqziUFQmuWx0Gs01fdBpw
	0JwQImqjBCHcxz4yFxMBsBHLqrSeFTZgJ2yYmBCl6YswwanL7r57WPUoDYdvdZhCRpROZdHVnT7
	OTRVi3Arh75i8+sZaeFdL8FyO5p4/V7kXwayyPLH+fURBoMVAQREcXOpnkgACloLuPq0fxdGeXU
	vDbhrST4Vw/K9N6leuVNS2//U8ig7zZ0jvFU+pQgvnsby6aluUv6mDRTnUUFjLPafz+WlGg6i8h
	guK/NmoRHbsH2QM/U28yRRXSapW7MuhYu5Bi0j2R3VoYxI05AOp31+E8hNJK2DnSiXkqiTWlWGW
	hQkvJtlOuoMbrL0IjSqqnihD1FUyQTZDyPxdW6704bjUsO4xmEeOsu5a6df1mCdyg/xNz47ESPx
	3LeunpoqpbxEMHzBVnmsxJ+e9fsA9B/IvmI1BE4mh+TGlwjagD4FVOmwnrvB5qcwvN5LFpM=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:402:b3f5 with SMTP id 98e67ed59e1d1-3b41c8fe48amr40164501a91.22.1796124457286;
        Tue, 01 Dec 2026 03:27:37 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm64157505a91.8.2026.12.01.03.27.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:27:36 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: mst@redhat.com,
	jasowangio@gmail.com
Cc: kvm@vger.kernel.org
Subject: [PATCH] vhost: wrap the in-order used ring log index with a mask too
Date: Tue,  1 Dec 2026 19:27:33 +0800
Message-ID: <20261201112733.96626-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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

Commit e244725e86be ("vhost: fix used ring index wrap in
vhost_add_used_n_in_order") made the loop that writes the used ring
entries wrap start with a mask, because start + nheads[i] can reach
2 * vq->num, e.g. on the vhost-net TX path where done_idx can reach
VHOST_NET_BATCH (64) with a 32-entry ring.

The loop that logs those entries for dirty tracking, added just before
by commit bfcde6b64769 ("vhost: fix dirty logging for in-order used ring
entries"), walks the same sequence of positions but still wraps with a
single subtraction:

	next = start + nheads[i];
	if (next >= vq->num)
		next -= vq->num;

so with the same inputs next stays at or above vq->num. The following
run is then logged at vq->used->ring + log_start with log_start past the
end of the ring, and the entries that were actually written after the
wrap are not logged. With migration in progress that leaves stale used
ring entries on the destination, and log_used() can set bits for guest
memory beyond the used ring.

Use the same mask as the write loop. VHOST_SET_VRING_NUM guarantees
vq->num is a power of two.

Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 drivers/vhost/vhost.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index dc97328756..80b887e151 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3206,9 +3206,7 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
 				log_start = start;
 			log_count++;
 
-			next = start + nheads[i];
-			if (next >= vq->num)
-				next -= vq->num;
+			next = (start + nheads[i]) & (vq->num - 1);
 			if (i + 1 == count || next != start + 1) {
 				used = vq->used->ring + log_start;
 				log_used(vq,
-- 
2.43.7

