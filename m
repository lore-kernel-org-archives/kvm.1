Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795895001;
	b=ykegI566K8XZOv0/j+X4hx2d388JzGkkrCJDgMbciCN7btiFazTdPyyRyT3sSrN3WGb4
	 c9NvQjgNSlVS7mGi2yb8uLE/VmdrKzyBzbYl287kE0HE2fKhOVgUnHvWq+8u73xcwQ+Hf
	 hFUsTF0xGTZxAfyfFjOFK6LwhVbeDFYfcusBUHx+cCWIUIf1gIZkjW1ZkecD810Dl6bml
	 rmL6pf7ddxE9ztksj4D1uKqkEjJDn0YaRFK09t1uHUysP10Wi1PzjO5PEPAkOkIblpkFh
	 UtFiWe60daJlLjAjSKgRiZ3Z7tG1et+dYOwoH5REAdNodJPW23xaf8rN+UA+TAs+F7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uAx5Po84bR8+OQqW2qZZkepup+nGhz/62iMd/tBeWjw=;
	b=dxiYQrHkPlS864dVWEvPZiN8wFFhawejjGa+e+YX5icv0wNn3iYuuHJrig/jRkH2dFpS
	 vEBiEEEIXdfswsM07RfjEe5UCWRDT2Wb+2fXYpXdio+XpkB1294uxBWn2g+ZmpQ+Kfsd+
	 1TJfte64djigfcs0qnobaJIN0F1taFKa3pxVBDgPlnk8T18lFTUAxGObJhR+8qO+N77NB
	 PoifapaYus2chmEbLarmexhUixRiTB2ZgW1btkSVw0J7dQZZrZpiO6yn2pmy6BD33PXIK
	 m/WL3SfSP3FKbNPKaZ3lbuzgHkB51S3BTYMHiP0uNYOF9pTdH8oGVKKJLBUtd+FhzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oZe4Szr6;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9910A606A325
	for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 19:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9910A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oZe4Szr6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=uAx5Po84bR8+OQqW2qZZkepup+nGhz/62i
	Md/tBeWjw=; b=oZe4Szr6FCrExif+kt+qoRxBLUW8c8PQ9k1ziygHw9lXtEzekh
	rLRFSRd3yaOKX42kFRw1BlYTIfOIzgGSdENWOr8q9Yse9SDF56a8UBs8AqmJY3Oe
	KtdbMlnCoRv9y96myWhFR3fdULfJBmzvxqoi8PYDaz79lEaYbljx/DrUQ=
Received: from ubuntu (unknown [183.173.19.62])
	by web4 (Coremail) with SMTP id ywQGZQCXUwHGLgtrS1lmAg--.25996S4;
	Sun, 29 Nov 2026 03:43:07 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>,
	qemu-arm@nongnu.org,
	qemu-block@nongnu.org,
	kvm@vger.kernel.org,
	Peter Maydell <peter.maydell@linaro.org>,
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Alistair Francis <alistair@alistair23.me>,
	Kevin Wolf <kwolf@redhat.com>,
	Hanna Reitz <hreitz@redhat.com>,
	Kuan-Wei Chiu <visitorckw@gmail.com>,
	=?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
	Chao Liu <chao.liu@processmission.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	bin.meng@processmission.com,
	tangtao1634@phytium.com.cn
Subject: [PATCH v2 02/20] hw/char/dw8250: expose the baudbase property
Date: Sun, 29 Nov 2026 03:42:41 +0800
Message-ID: <369a0eac27aee26b517c022307594994f6ace13d.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQCXUwHGLgtrS1lmAg--.25996S4
X-Coremail-Antispam: 1UD129KBjvdXoWrtF45CFWxGFWDAFWDAr4xWFg_yoWDAwb_GF
	y5uFykXrs5XF1fKrW2kaykXr1DCw1rJ3ZrJFs7KFZ8W34kuayDXFy5CrnYvr4293yDGrW7
	X34kA3yIka43WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbdAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXwA2048vs2IY02
	0Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xv
	wVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r4a6rW5MxkIecxEwVAFwVWr
	MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJV
	W8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0pRenmiUUUUU=
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/

From: Chao Liu <chao.liu@processmission.com>

The RK3588 SoC clocks its UARTs at 24 MHz, so the embedded serial
device needs a matching baud base to calculate the guest baud rate
correctly. Alias the serial-mm baudbase property on the DW8250 device
so that the SoC model can set it.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 hw/char/dw8250.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/char/dw8250.c b/hw/char/dw8250.c
index 80ace7f7a7..a888ab207a 100644
--- a/hw/char/dw8250.c
+++ b/hw/char/dw8250.c
@@ -109,6 +109,8 @@ static void dw8250_instance_init(Object *obj)
 
     object_initialize_child(obj, "serial-mm", &s->serial_mm, TYPE_SERIAL_MM);
     object_property_add_alias(obj, "chardev", OBJECT(&s->serial_mm), "chardev");
+    object_property_add_alias(obj, "baudbase", OBJECT(&s->serial_mm),
+                              "baudbase");
 }
 
 static void dw8250_realize(DeviceState *dev, Error **errp)
-- 
2.53.0

