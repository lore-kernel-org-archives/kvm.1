Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822494;
	b=iU+cCuGZ76Z8WCFei/nL4ERlszjiBoFZSnLlwmyImLuLOY46hFOezztNkV6v/Lj+hPgj
	 zA1pdAgWLH+5H1WqaZJ6KlQpKb2gleMIFRzQy6VOzdSoyqBwAoe6QWgg8PvXCLnntdhIw
	 z8dP4nv8DSRtmY+hbZBRE42hi/H6rD30E5JLJZswfE8MEZ6LQl1wnMx2oytmDqRgjLKwb
	 pIqd8ocv3NXp0imfloGDbgjX6vwRS8eun87i8htio9mcj9xgDo1nEQdeu34NR84+bFm/F
	 Q0jEB+OvsOSZ1r6oNCCbuid7ysHbmhIaNRL/ItYmN/YfHPqx+LJk77A/qVN5UK0yeBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZXhh1cOYtypPz5w8bcIFdeRjJB35/D5MoZ8+14qqi7M=;
	b=b/rO6w6MWrT04SS4nCliIBLtfSGDzYtHGjgMAD1mw3Sz8L/N4aT+N4cyb/510xDK6kqS
	 QBeOjvrTDdRojukU6KHoMT78vi9w7tlzO5WUzBfJZHWpk7cKGPiCdPP8breUVDbWjpGYX
	 X2jxY6hK51qAWIfzSb3olMZppuzwK7jDK2ILNStmI59qfIrNO7t3VTtXHATS1xOJVktW9
	 TIz7DxPtBsalYrrbYNVDepdgWG9yWALUCgdddPeSexs640OWKcbNITx+uBSuHdBGCOLgJ
	 3QtT16ci33P0CsdaNX8pD9gtJ/+s6abU7gZ97++nPCr8/DiMbZ5bxjiBNj7w3t6nw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSfIYhC;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B45A606A685
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B45A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSfIYhC
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b903d98bf6so3067757b3.0
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822493; x=1798427293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZXhh1cOYtypPz5w8bcIFdeRjJB35/D5MoZ8+14qqi7M=;
        b=oMSfIYhC8P+/x+tstlXls61/eAQPeIT8BUpafapVAA23XUhVlJ/MVNPd3MY0G+fODr
         ocYpdS/bX14R0IyKoqrLOy4w2W7erhXl5n84TYb/X4T5OaDg7ZAtgJlvfhUAiFolp76Q
         1JUW+SAK77oEJQfcw8lg5Ix721t2gNSCgLJvW+/LBuUcbr4N4/49z8f9pO1hMiFXxGGc
         fLnsQ0PiqspReofBw2+OOJWCKLf/InnLR2kb/uL7L3YxYYHby5sqLQyf5umlkkFZVlfd
         V8PEO5mq0/aZAFGfv9TbsYjJG0Qb9m3iorDl9sHEuyiy3kdpywFMQqGbJqv/chcjIO5Z
         D8wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822493; x=1798427293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZXhh1cOYtypPz5w8bcIFdeRjJB35/D5MoZ8+14qqi7M=;
        b=KTz49dELiMj8Hi0urwlXUnt0sUe/D8YdBB4p2O3lK8b02SA0z0Wi+o2DFhLDYsFduN
         QqufhH2pvsGMGhR4XueTJthv8BzLDRrphhZTjKM97xAZhLcFCYoYopADApwZ5mGA6u/t
         J3lH6Crdi6Xy2XsBdK94KmUyv2rRAQvFV1yj9NONlZR/ogo0OzxPRdU1whbwkdeuNAzx
         Yr+8FeV7/4mV18ItUJiBhExcu5UsHo5zir6Kx510c8qL8er7vJ/f9flLj76RYHovk8RN
         QUANSDayoTMWN0h4fV27DyEAhm9T8cyA8JZYYlX7YcB+vZJsGOw9joJ9JwLHz5yP3+LZ
         FHUQ==
X-Forwarded-Encrypted: i=1; AL+hErHu2zQwq1YqP6ripkhK78y1k65y/+d86qMrnzF80hzHEChTJGgLEmblOodUSMRevWKl/9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbg7I3TpENgd3O6cx8AhzEgYNmlotmqAYQH5BUr0RS5iv4xu8L
	Sbuc1+B6Etb9jS3d9PPvkfRpXffvuRJtpILJ1KNYY/h/7+VtXSxZ2qRx
X-Gm-Gg: AZFdTZcDAKt/Kd3Fu9eD8db4+Xet3CmSjbD8R/p+5TgfDKizKhGE0moHApHgoV6X0uu
	pzmJffx7/LQ69fmUo9jw+5X1kWgf1BgrgaiG1vJAu5F432uQs+KbDqxAWudsQYG0NAF1qhvhtTR
	wNwq+5dqWUUoxj1MCyXhAp9A6IxBevmGpr1/O/1z1+U/G+WwY0sgq8mePuuw7Xjw0AHtGJEOmqI
	L5AVvqdxB4qESP+wQxgvL0jrAIlxsT0xcG3t1tMGMGiNaATD1waERk1e/gAx5mqC3k/Wp+LFDWh
	ETBTfyRmsT+KZXQnqSxwv5choqyGX6wMvwaXMnqUdG2UQnPxjMbaCSOQtj8k5E4nDh5JAeRm1Mc
	aBRAz/rCp4K9Jls6U0NkA7wjeZr9sCkDZDQvqsdoGJy7TVOT9opnhHZsRX2zsujwHVA6bhGj2P2
	vnSCTqqwHq0sMpsMsbDo8bn/XZtXm7lObZcIpD52nmLcKDpohUhkOAypxSd+lmejnhFspdbVIJr
	D1J33Lq9vI/0JjxYp/cBk21/ceFUTLS6XbwWVjmb/oPmEUp7pBxOA5Sh0KR4Nu38LMI44vAmzus
	lqyV21E9uvRggsQ6yLSgwENOKRNSSsba/Q5t3ELOzEbaPlQII5VF0fIBlv7r5OwUZ8OiM/3C9vw
	a+WfiTvE=
X-Received: by 2002:a05:690c:a40a:20b0:8b8:fcbc:44a8 with SMTP id 00721157ae682-8b8fcbc4831mr3590827b3.17.1797822493357;
        Sun, 20 Dec 2026 19:08:13 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm8437147b3.17.2026.12.20.19.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:12 -0800 (PST)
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
Subject: [PATCH 1/2] virtio-pci: Reject admin results longer than the submitted buffers
Date: Mon, 21 Dec 2026 03:08:08 +0000
Message-ID: <20261221030809.2623255-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030809.2623255-1-jameswidner2@gmail.com>
References: <20261221030809.2623255-1-jameswidner2@gmail.com>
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

vp_modern_avq_done() stores the used length the device reports, minus
the status, in cmd->result_sg_size and checks it only against the size
of the status. A device that reports more than it was given leaves the
caller with a result length larger than the submitted buffers. The one
caller that uses it, virtio_pci_admin_dev_parts_get(), passes it to the
VFIO migration driver as the length of the saved device state.

Record the length of the result scatterlist up to its end mark when a
command is submitted, and fail the command with -EIO when the used
length exceeds the status plus that length; refuse more than U32_MAX
bytes with -EOVERFLOW. Clear cmd->ret and the result size at the start
of every command, because callers reuse one struct virtio_admin_cmd.

The next patch closes the problem in the migration driver on its own;
this one is hardening for later users of the length. The missing bound
was pointed out by the Sashiko automated review bot (link below).

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Link: https://lore.kernel.org/all/178835473869.3394541.13020013369139989380@kernel.org/
Fixes: 704806ca400e ("virtio: Extend the admin command to include the result size")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: the callers that ignore the result length were read, not
run against a device that over-reports. With this patch every admin
command fails with -EIO when the device over-reports, also where the
length is ignored; I know of no such device and have no hardware.

The public review asked about clamping result_sg_size. I fail the
command instead, because a clamped length still presents bytes the
device may not have written. I can change it to a clamp.

"[PATCH net-next v24 02/14] virtio_pci: Fix sleeping under spinlock in
admin command path" (2026-12-02) moves the completion loop; on top of
its patches 01 and 02 this patch applies with offsets (text only).

Base: vfio next f920bde87fe6. In mainline f9a8dc781b30
virtio_pci_modern.c and virtio.h differ from that base only outside
the changed lines; the patch applies there unchanged.

 drivers/virtio/virtio_pci_modern.c | 22 ++++++++++++++++++++--
 include/linux/virtio.h             |  1 +
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 922e2df02..8f64e74fd 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -64,10 +64,14 @@ void vp_modern_avq_done(struct virtqueue *vq)
 			 * In this case, set the size of command_specific_result
 			 * to 0.
 			 */
-			if (len < status_size)
+			if (len < status_size) {
 				cmd->result_sg_size = 0;
-			else
+			} else if (len - status_size > cmd->result_sg_capacity) {
+				cmd->result_sg_size = 0;
+				cmd->ret = -EIO;
+			} else {
 				cmd->result_sg_size = len - status_size;
+			}
 			complete(&cmd->completion);
 		}
 	} while (!virtqueue_enable_cb(vq));
@@ -129,14 +133,28 @@ int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 	struct scatterlist *sgs[VIRTIO_AVQ_SGS_MAX], hdr, stat;
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_admin_cmd_status *va_status;
+	struct scatterlist *sg;
 	unsigned int out_num = 0, in_num = 0;
 	struct virtio_admin_cmd_hdr *va_hdr;
+	u64 result_sg_capacity = 0;
 	u16 status;
 	int ret;
 
 	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
 		return -EOPNOTSUPP;
 
+	cmd->ret = 0;
+	cmd->result_sg_size = 0;
+	cmd->result_sg_capacity = 0;
+	if (cmd->result_sg) {
+		for (sg = cmd->result_sg; sg; sg = sg_next(sg)) {
+			result_sg_capacity += sg->length;
+			if (result_sg_capacity > U32_MAX)
+				return -EOVERFLOW;
+		}
+		cmd->result_sg_capacity = result_sg_capacity;
+	}
+
 	va_status = kzalloc_obj(*va_status);
 	if (!va_status)
 		return -ENOMEM;
diff --git a/include/linux/virtio.h b/include/linux/virtio.h
index f923e42cf..4ba704b6a 100644
--- a/include/linux/virtio.h
+++ b/include/linux/virtio.h
@@ -139,6 +139,7 @@ struct virtio_admin_cmd {
 	struct scatterlist *data_sg;
 	struct scatterlist *result_sg;
 	struct completion completion;
+	u32 result_sg_capacity;
 	u32 result_sg_size;
 	int ret;
 };
-- 
2.43.0

