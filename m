Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049384;
	b=xzPjZShcxRCtO8dLC98/dU+AfRfgyIBshvZfA2JEXA8IW8dasqXSk+n2oy894sLnV5il
	 xhbI2JtHzqI3miyc1Bu096o0nuzdyxjfDJFuKYHd2tig2Hc6Egl2rcLGrF5fNklS1rm5y
	 yEZIR5AnVdsIkimZHLzlyxnJfbiQgVKn70AvwJQGkV6j2ntcYp7edVYjkXZog4snUQ/tM
	 IrX2LnyzIBzHbleMi8kmb7c7lfNRvlEAUtMr1P9xrzQdJWWac0soC7zJrEoFzklTMHGaG
	 wb2VZ0M21zKegxpDg8acWsrvZDiaoMidD8FkX6+R+G4CiWb3vdJosMbDSzDfamPjocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049384;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=pLW8tbk0dIaenojvRPfkFqqSPdnuxbpD2U8/pZLE5jg=;
	b=r1jWd7yjhR8UZcvs6/cMU/u8KeJxsx+00DU5EPlfZw0TKCNzpuX8hE8FRkBxFSx0ehBW
	 VSXLgiHHzIoMUtqFVbKU5tCxwkN05evbpKIuwoPZVHqFrclu5K75HXEEjAesI9/2XD8pI
	 SNGIdEmNQMOoefHQ7Zj1U81tXX31lgF+/jOYekXidGQj6ba0W4v8dOPQ+29ftU5SOI/zy
	 iJoM1O+2J7aT0A3zjtk+Sv4wgCshM0/szlc8E72n3tG/QqAcxkoggg4eiyd1Twa8XlGrz
	 Pe3iQhdsEW8d7gadO/UHno/1+vwQ1lAAFv8ZFW0wAt978OO3UY3gMcmG66+P10v8RJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=casper.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=piOb32cj;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D315606A325
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D315606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=casper.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=piOb32cj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description;
	bh=pLW8tbk0dIaenojvRPfkFqqSPdnuxbpD2U8/pZLE5jg=; b=piOb32cjGc67gG/wAmec1LzOJC
	ibwo54NCzQ/TvKK73ldXokjjFrDeY/9cfyCL3CDL3DgOIQsIeVfZmwFbUYrqr863Hw9KGHMKTZnpn
	RabRhKxaHZviz0uEiv0b+t1BxEXFBRQEJHSs4pai1e3av5ixY+HMafNcq+rLjK6eJ54hVYX+SCQHS
	XrusDAQFQRCUjKZNs2j7353Jly2tk0DxiuyiYVhNk7mABNkydCov0xU+t3WCGG0zrOKygGwz5zXxq
	h+CkQ+pNZQ+HhfXOLcV01dEKbBc4vWlZ8M4EGdAqgKgsrhQ/PNeA0tkLpbdBw3wjw9bi3kVVhA7Bu
	62ftKg/Q==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UO-0000000EoKW-1oNY;
	Mon, 30 Nov 2026 14:36:20 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v5k-11xg;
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
Subject: [PULL 09/21] i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
Date: Mon, 30 Nov 2026 14:36:07 +0000
Message-ID: <20261130143619.219423-10-dwmw2@infradead.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Sender: David Woodhouse <dwmw2@infradead.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by casper.infradead.org. See http://www.infradead.org/rpr.html

From: David Woodhouse <dwmw@amazon.co.uk>

qmp_xen_event_inject() reported the invalid port with error_setg() but
then carried on regardless, passing it to set_port_pending(). Return
after setting the error.

Fixes: 507cb64d6e66 ("i386/xen: add monitor commands to test event injection")
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4525
Reviewed-by: Paul Durrant <paul@xen.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/i386/kvm/xen_evtchn.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/i386/kvm/xen_evtchn.c b/hw/i386/kvm/xen_evtchn.c
index d0807f5fec..7fd8c3f318 100644
--- a/hw/i386/kvm/xen_evtchn.c
+++ b/hw/i386/kvm/xen_evtchn.c
@@ -2342,6 +2342,7 @@ void qmp_xen_event_inject(uint32_t port, Error **errp)
 
     if (!valid_port(port)) {
         error_setg(errp, "Invalid port %u", port);
+        return;
     }
 
     QEMU_LOCK_GUARD(&s->port_lock);
-- 
2.55.0

