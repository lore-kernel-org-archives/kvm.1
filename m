Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049388;
	b=Xx7wfa5C9Oh1B6sCcNYzmwXKYUDwWLZiVYDmS+2zSEO7kayHLETBdMB+o5RO5+/1cKuN
	 Kp1GALzkivWspBmkdy82l71T3NymeRo18IDUdeUSgbh3ElIs4oqgUwGH113/eF/Xp13ER
	 vY981gciNERHlyl46foWRww2xwG7xYh2cf9fMl1ba+ItYxLepfe0Wb0FTHfXKAw/1kWHu
	 F34i38jct6Ij6inkL7+47ggb7cOV2ArWWMnKXtabnJDxOhvOEQOxyKnDr+iUr3Yvjf4YP
	 vbAvMmLmB2/FuI9Ge7V1xY77FWuDAhuJcXc2FD/Cm4AjTPkjb3gPPtoQHlSWcnXwc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049388;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=3fdjt108bKWnyNfLjI4zCCQIkzjMoyKbH99X/F44oWg=;
	b=oxF+FojyuQ5LWh6R4ruXD6e09Hh3UfZ0WXTuUzAGzZur5Tm43lJu4pXkk4CzRIru5caa
	 IJdxZblPEtvFtQx/uuiZIY7phUW+nUH+DSkbt0EzckULsX6zN5pzm5jfvtVU3DT9QHC/k
	 EN+zNvNJ0qFWXuM1FBxogL5bc08tNWMTtupyBSq4JWgchl8PEZfYRuBcXjPaimzvh+FrP
	 apWyOkA7LxuqhKxdq0Rx8o7lnu5SiWUth+XqbnkaUKLYb9Puth1nkQH1P3sRofwp3Duzf
	 uJBykG6QXwN2Evi3hjNT5T8KCYI9D1Ej8npUkP1s1sdEPq9fF5HGBI2ai5JphxwMhsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=desiato.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b="dMI/z9ay";
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C02606A687
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C02606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=desiato.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dMI/z9ay
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description;
	bh=3fdjt108bKWnyNfLjI4zCCQIkzjMoyKbH99X/F44oWg=; b=dMI/z9ayD7nxbG5g9yjX8p78Wu
	M4gGyGpDupxCmnSkYYN/Rcmjq1ZTHCPpW8aCJsRzFjZATFbBRKxbcqtzcq8JZmXKGrZEVs037HRVH
	+kX8SDLuHuctO3vwCNdrXeX14XxNtNChL04ZbM5oNwrcIEKUvVTOBjkiuelxyaI5eXqW8I8EMyM0G
	hZLGelqPZpPgSH9awVTqheRtzM9DYD2jcs9VvCdSPnoH+pdqwEUF6b+qmIV0/78/dNn5h1NatYIPN
	5zd2FcPkMnOsDpSw6VDrSfd0rvK2vTyTHNqY6+Qdy5o1Rkn4jTAo1h7yI7vW+EDfAMiASZbjRtMaE
	zvibADjw==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UQ-0000000A0xP-3QZf;
	Mon, 30 Nov 2026 14:36:23 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v6J-1yIg;
	Mon, 30 Nov 2026 14:36:20 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org,
	kvm@vger.kernel.org,
	Paolo Bonzini <pbonzini@redhat.com>,
	Peter Maydell <peter.maydell@linaro.org>,
	Paul Durrant <paul@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony@xenproject.org>,
	"Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	=?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
	Hui Peng <benquike@gmail.com>,
	Mark Syms <mark.syms@citrix.com>,
	Feifan Qian <bea1e@proton.me>,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: [PULL 17/21] hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
Date: Mon, 30 Nov 2026 14:36:15 +0000
Message-ID: <20261130143619.219423-18-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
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
Sender: David Woodhouse <dwmw2@infradead.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by desiato.infradead.org. See http://www.infradead.org/rpr.html

From: David Woodhouse <dwmw@amazon.co.uk>

Disconnect only unbound the port, then dropped the pointer, leaking the
handle and its file descriptor on every disconnect/reconnect cycle.
Close the handle; closing also unbinds.

Fixes: b37eeb020123 ("xen/9pfs: introduce Xen 9pfs backend")
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4523
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/9pfs/xen-9p-backend.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/hw/9pfs/xen-9p-backend.c b/hw/9pfs/xen-9p-backend.c
index 6e26a445a0..612f19c45c 100644
--- a/hw/9pfs/xen-9p-backend.c
+++ b/hw/9pfs/xen-9p-backend.c
@@ -392,8 +392,7 @@ static void xen_9pfs_disconnect(struct XenLegacyDevice *xendev)
         if (xen_9pdev->rings[i].evtchndev != NULL) {
             qemu_set_fd_handler(qemu_xen_evtchn_fd(xen_9pdev->rings[i].evtchndev),
                                 NULL, NULL, NULL);
-            qemu_xen_evtchn_unbind(xen_9pdev->rings[i].evtchndev,
-                                   xen_9pdev->rings[i].local_port);
+            qemu_xen_evtchn_close(xen_9pdev->rings[i].evtchndev);
             xen_9pdev->rings[i].evtchndev = NULL;
         }
         if (xen_9pdev->rings[i].data != NULL) {
-- 
2.55.0

