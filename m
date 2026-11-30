Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049388;
	b=wpCp22ObGhxsJAEUlIZ11FYDqfoMtzbM7xtDB/KsMYa+58WtWLr3ddqOANZdz5kI4ucu
	 8TE3hver9WS42u9O6VRJA0YqUbsBaZY74Q6+EG+rUWRabRqpwftgV+9NqbOinLq0Hdy6t
	 +jFXUdOXlZZ1ogCirmglwwq7QoKt42p0Qz4QjndpcCflhbOPuTBl1cvHFT0LcUMZRsjix
	 hBS2052NEZuY5Ou7DrHtEw3wl8VzwRQvXuapd5Uto1ltX8WH5LTx5O9l7l/bwEzbhGSEb
	 oMnDc0eerOxfQ+HuJQwq8rrFe0ZgUXcESF9PrClLPgs+2aP2Ha5sK6jAeNCIqi4TiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049388;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=HhLSRUtNLidxZpJVEDtcXMScGN8AJTMbwyaoxdgBUe8=;
	b=bFC4aNFeECt27boB0eJLaWxNOMEDaOJyR8xTHC9llZLZh3i7Rm0GO5A4zSs/AETi1umh
	 MaQGRc9H2wUwTJo2Aq9E1nPpkFLcb2kMxf6RgaRwWOQjnLrnrLK18hg2/GqghNvpIUM/d
	 FrrJf+lqHXLDl2YQNZ+Bg6nA1uNA+YxKj/2mZp1lhBMqoxdcRdtovrusr9s6v6St8GxUJ
	 A3yMg8evkdG9JRsxyLUsLStP1GXRcGLR5i5cbaxY3jVY6qDinNboAMQnt52SXVDEMn38C
	 adMPOBTD5L3gYxYduZEKMI/bglAUy6nPcXKlS/IcA3J4ENdcl8wCAPluekmk3RaDQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=desiato.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=N7MIkCcv;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BE2606A686
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BE2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=desiato.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=N7MIkCcv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description;
	bh=HhLSRUtNLidxZpJVEDtcXMScGN8AJTMbwyaoxdgBUe8=; b=N7MIkCcvqiM7urHJ5dp2Dk94Ji
	ird3CS5kvicgK++y22BEGns7cj3gJD7ffqtcAbjfKH8G1/pDc6lWpLOXrt6L91jFuhcxEloKRk5nd
	xSQ5DaabGv7rGOla8qginpMwNMnAGcsaU4Cb1ajkDiL7m5XkBPHJt7FSINGpMudeIhR2KUTaBq5QP
	ekhBAlmqlsxoyjBRWhbktqPYwTP8As0RU482c30JyezAc9SXkO2JLCSJGjt3E4ChBCoEahRxzymg0
	n2FS3OSO2HmJ2xynUGYKZFzW+e1p5DvvKyS5Yny/jgkyxq/Gdev42bffwTzRNKswauQsebjTr7Y1U
	aqAnHV5A==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UQ-0000000A0xK-3Qyx;
	Mon, 30 Nov 2026 14:36:23 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v5g-0w4j;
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
Subject: [PULL 08/21] hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
Date: Mon, 30 Nov 2026 14:36:06 +0000
Message-ID: <20261130143619.219423-9-dwmw2@infradead.org>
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

The empty-word optimisation advanced pirq by 64 on top of the loop
increment, so the first PIRQ of the following word was never examined
and could retain a stale device binding after the device was removed.

Fixes: 6096cf7877bc ("hw/xen: Support MSI mapping to PIRQ")
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4525
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/i386/kvm/xen_evtchn.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/i386/kvm/xen_evtchn.c b/hw/i386/kvm/xen_evtchn.c
index 3aff01b5d6..d0807f5fec 100644
--- a/hw/i386/kvm/xen_evtchn.c
+++ b/hw/i386/kvm/xen_evtchn.c
@@ -1701,7 +1701,7 @@ static void do_remove_pci_vector(XenEvtchnState *s, PCIDevice *dev, int vector,
          * and cache lines).
          */
         if (!(pirq & 63) && !(pirq_inuse_word(s, pirq))) {
-            pirq += 64;
+            pirq += 63;
             continue;
         }
         if (except_pirq && pirq == except_pirq) {
-- 
2.55.0

