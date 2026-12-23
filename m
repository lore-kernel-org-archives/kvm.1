Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987419;
	b=oquREfef5VvQCrCrHuHLm0z1BELZ4iBc0nTp6/5/04GQX/v1KDV8E5+xJJNkqVLJajck
	 NYjd5vXNe6BaVmR9U0GSgjqYnCrjMHFDuTv7kQ9R/3gQGPs6G/QLfztQATtpP2s0jjlBP
	 BeYVjbxniE4srOo0dJcfVfCoEijW87RRlx7YwaNNKDqCvXv/oOGInblcvxOw20QhTmpkj
	 EjK3tUwQsCKwSD23NC12Y9AXXl2CUNXjf+sh4X565htkwDxZ9aEI9vEJgqUhlyJVyt4Vl
	 sq7btNURnREtplyjkY6MBYmtfTeP6hy0D8DWNAnMlR5/ZFt1vV2CeNFuQs1xgHpJlTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987419;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zHlhciPF+oe2qvH3as3/IKi/MBdD4DS+F5OuuRGwDMs=;
	b=20opmDQCN95I5R4Td2yEkjsvuQDzr+eznEYb5dk/4BvkgbxZarlikCxiS+3khbQWybdb
	 hF45hw4yb2Ebk8J/5PW+RgIfdPFjYM/7BOkpPhoTV6wkXeJsewoSWlkBy3DEldzWEjWuO
	 GJq+3UZwal/+KoDLuEUpBEN4MGshATvurGCrFcSh8mrvtkHtX9x/Y5dSeNArvOnb7iiW8
	 FSoVKrJFYZ9ZEa6z+rTfgHO72lYhwsFw5zOKrDlzqzLsiBKhVlX87fUjemzIcdXkPqZD+
	 oQxxiGcWzN7Eg0ErbQQoGpQUJmRF3nBjm/N9etp/b9JO8TuDsEcD2vH7+2PszHwuK3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbFA75lb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA94606A31A;
	Wed, 23 Dec 2026 00:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbFA75lb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797987419;
	b=GLA4WXJ4KrqLALiXTD3LiR0K3GiXXP2aniYZke1axbsHDfrVnkCIUivdDrf5tR1rlXDC
	 wYLkvJvgatRXwaN5vUCVqH8fmsNiBnw+Tjg/+jFWCqV8WatHRS87CaHkYpkYsOpy4mjLX
	 Sl0BsIyLFi8P4jOQHR3fh6d3yUikRR09Pi663bAOReSnSuTWAbwzDGR/Hx5RTK12gqU8p
	 FeGBuOpPnGskcr22r5u3xZpj+BCMEZbdHC4Fbbp3Gxn/Jwkb0RMht28uzTt7l22PLCZm1
	 U+GZUzvyY1JlG4NolX9D5feDK6lmKMlgg8fd3ekjSRqJDa7FTMGtSCwNut4ECwt5Zew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797987419;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zHlhciPF+oe2qvH3as3/IKi/MBdD4DS+F5OuuRGwDMs=;
	b=WqniCwReJqkBOU+frtnPQZe4zblaIX217BVB5/jQVWq1Q4HlquLfmbChovQhwu8CT8Z4
	 N3NtzTIvEopxolMd8sQ3fUmdOnrc1+3LW8OCXa+luAJPkYqLzq2Jbl+S8/vxEjfPt9AaT
	 1237+/w1OJd9+GwJYVyMROAz7LCCxYEnmecEGmiWWpoE3nOB/kqCK8Fk165ftQhVHgzWs
	 Po8xiexkWBUXQ+KQfano6T7as32I/nM9OUXkqmVFOORiPiWRIhYYpFqxz3oUVDkOaSa6p
	 xdP8bY7EchL3YLiTLpoUAd1lWDWkWSxyOiQDX03j6B0hhDfk4oYNM0/ZZMUpPGHWr1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A24141F000D9;
	Wed, 23 Dec 2026 00:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987419;
	bh=zHlhciPF+oe2qvH3as3/IKi/MBdD4DS+F5OuuRGwDMs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UbFA75lbxLQFrBBNocMQ5m9/JM7mzK9Qpb3ycnxQntC3UvjG85TEual3FpnlSlF5b
	 iNE/iA7kSAJAGwRTMo5LtADgoc+oND83Btis4eeJnlr3lLt9D2n9qtCw6flkYOrLXG
	 unyi0EPJATDu24DK4FQ3BhWAlJNL48oBHVBY/8aFWWgE7HD/I9nYG2vk8JtJxgTykt
	 0iwjoVRfjvi8nnvQWBqMe9Hv/XgUECSXPKrq35hpowAYHlGl448p1r/PtAupHmrlyQ
	 nNf6GQ5Bf1jvYzKFL3F0MWfAqd2vCXTrQ3A80DqsCYC7Tb2oq8IgabiUh2ch0Vsx7K
	 9SxV9xZYC4/UQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02CD756C8F;
	Wed, 23 Dec 2026 00:56:58 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 22 Dec 2026 18:56:58 -0600
Subject: [PATCH] vfio: Reject a zero-length DMA logging range
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-kbug-l3195r-v1-1-25ab92812a61@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAFkcK2sC/yXMQQ5AMBBA0as0s9ZERwiuIhbVDgZBWkQi7q5Yv
 sX/F3hyTB5KcYGjgz0vc4CKBJhezx1JtsGAMWYKEeXY7J2cElWkTuaJtinlsc3QQihWRy2f362
 qf/u9Gchs7wLu+wFI4/NmbwAAAA==
X-Change-ID: 20261222-kbug-l3195r-83ad5e80d62d
To: Alex Williamson <alex@shazbot.org>
Cc: Yishai Hadas <yishaih@nvidia.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797987417; l=1729;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=tN4F8TOck882GB2s75Cf6lrhEbB+yJ8VpipRzsHwpHA=;
 b=/iimB+9ZOpgsmiz+3MweRfDzb+pq0yqmN8mOHCYm9KQz//nTY7We+k7se0WrEsdaDL/sOOoBd
 4qNk5WDuYBOAYWTBqntchTYMi7EU0s8kTtSJB7+I/6p1kmt+0HbC4Cp
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

vfio_ioctl_device_feature_logging_start() accepts a range with length
0, since it is aligned and does not overflow. The node is then stored
with last = iova - 1, which is an inverted interval, or [0, ULONG_MAX]
for iova 0, and passed to the driver's log_start(). mlx5 and pds
compute the range length as last - start + 1 and get 0.

Return -EINVAL for such a range. This changes the uAPI: a zero-length
range was accepted before, but it covers no pages to track.

Found by a static analysis tool.

Fixes: 80c4b92a2dc4 ("vfio: Introduce the DMA logging feature support")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/vfio/vfio_main.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/vfio/vfio_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/vfio_main.c b/drivers/vfio/vfio_main.c
index 4e5d738ccf4b..4618fc501dd7 100644
--- a/drivers/vfio/vfio_main.c
+++ b/drivers/vfio/vfio_main.c
@@ -1114,7 +1114,8 @@ vfio_ioctl_device_feature_logging_start(struct vfio_device *device,
 			ret = -EFAULT;
 			goto end;
 		}
-		if (!IS_ALIGNED(range.iova, control.page_size) ||
+		if (!range.length ||
+		    !IS_ALIGNED(range.iova, control.page_size) ||
 		    !IS_ALIGNED(range.length, control.page_size)) {
 			ret = -EINVAL;
 			goto end;

---
base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
change-id: 20261222-kbug-l3195r-83ad5e80d62d

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


