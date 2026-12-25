Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218097;
	b=ewUbL8lw0BXWyD6UqJ+AjPyDJNm/PJTznb0IDRckGOGXNiq7GnjF3oh2aE/oNWkdy7VQ
	 YNcTPUMPyQS/adV2Xm6DTU8DV7sbJURgm8x2pe7gLHVPx0zyg1WZg48Q4CyXOsNeWAgY4
	 LoyFNci9swhgPCw56IH8fH5+FqZ6QIWljuckvvUAFlZiWVaf8/4SBM0N+E21Cpvi/+JaW
	 RXv31gA3noHQZRIQlOSmYYowN3J3294G0VEkY7BRUpYtcnLL2MSf0uQO4Iy/wv7mVs5mG
	 offCANHJXcWRhdRFAjjgey0CQNVLHoWhiSoJ2PCpt3ee2WUy9e54IAtIA6euYaySBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
	b=ELdD6LPsNh466FONO//Eev1d0OUztu/a51lL+zvBEJZDJGqltSZQyPcAlpTHo8RKwq8o
	 WzVopRZouHY+2iHBgTDhkd6Hpd4jFXN/31/5sFX3XrD32MnPnMT1XiMUxIgUTp3nJrry4
	 /EvZtVlb4R+4n48EUBT/kTXW+tLAGO5tNhTzbzfAXUyQwhP8jE3MZ0ktzjZPM9CheZtVE
	 sdrGphUx9UXSaMUR2Nzz5eAzTPhvYDienhkXvNOgVeHLBBaaIuFm8xivYfddtB9pv5w+M
	 J5MQmQi0k2pg+QaIA49EJRDJL2XI2W5Fc1peR/1qX/KvZBsS6TOl1VReP3RrzyFdSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XUFjAsRq;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F20606A321
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 17:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F20606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XUFjAsRq
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-926613a5cf9so5176486d6.2
        for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1798218095; x=1798822895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=XUFjAsRqKcP+umMB9Rahh/8NUhppANq1XcUV6raZ+YlCOtwjdGaUugH74xpW73rFnV
         GoPuaiX0dPK+HwtLTuSNSOG0WdImwI6bBiWlx+X8HEFwgwwitCMUl2c9q0ZMRIBMyvHt
         udUcP8lHqTqf1oc63tC0eoL6A/O32Ml3EncFZNZJYMxXq0tefxKrePZoBtObrL3NRjrx
         x6rNTNvLiLYflQ2ppcSNj7MFpOkcigxk4iEJl/7wTPFDSOFVW9gDx1YeV8penJoH/ylO
         3oQW0QWasQAph6YUYrw+HUcgOmIXYEoSnTeavpbKTTTgfRBbyZuquPdlMH3UptgZp20E
         ZKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218095; x=1798822895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=EF2+AG11CJKEKW08GwhTPZOlkn3xbuYvhueB8nhWbOarZwaucGPcYPyxc3Iz7lKH8k
         6OiCmzhF+ye0UKYZVM3MAKAkie6ZqrfrUj3dNmKZI3T+NB3rfyFKDV09BlCi4+YzWj9/
         M1uVcq2rc163br4XfDhKCP3euc3f47tJTb1v/cqyykVj2nuSLOWHq2gjtwrMnRwFeDY1
         +1FVBfkJNzfVB6xvdHs7PHjyYZuMpOnZXueGSh2Y12Si7ddLQXHnMviPIseQ5F60ykzV
         p76qRB6wbII8b0cLOazqqllIAfLkId0S78q3rYy1dQdPxXOFe6t95w2w4sQp3tvuU27N
         L/rw==
X-Forwarded-Encrypted: i=1; AL+hErHxEXyQIRdsQcNUq0ALl0CVhKuvGe3qk5OkQwSzZRtu4tTsTb4n08orZiGdk9UX0OT3Dsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqlkq+oMF4KzLooceIdL7BkohArds837MCbuZQdQwy9JIb7DLc
	+Lo+mps/sGTNbf570ZkfGKcDVI6Jl9wwl4CAh5bU9666tbf4LxBM9ulN8B5CBOZD0YM=
X-Gm-Gg: AZFdTZc9Zhrp+z+u1V7PcheZBPalFTtoaTi0FXF6c47d02tedYtKVu21GWndE3UWtY0
	jTljwlhO/D3B/OZl58dj0PMrxKGpGsIpnFgRLNe3JmRR/rMOYQaPW7t0ZKQSmu8/cFjCFlqMdwX
	f4WWxWkBlYoh2BP8Vh9hATe7vO7e8vtr36mWNUJLaO0PQBK6mjOld7w30nd57xI/HA4rViEMa2r
	xEvHPEdZRbaW4LSxR60ubCz1EkuIcxGWOAy8bTdgZ/EJqm8ijqhlHPa7VRTOWZMepIhcS4WPFuY
	FOCBXPp09Ko/X3FY8XAm9N20cdoKych412j8qPG/FV48wDBGK1zX5l1los3C1/NlNnDxjUtfaIW
	MpVOQEy79FO19WdIvGm3nuGXifDcZWjBzQJCA81DaEC6EiYd0PLK9W1FByS8dC+fu6Yg4GHo88R
	nt6gmfllVRIiyDbZtaKtznn5vP/Y/G/2FXpidnGL5AGi7IBQqYd1LRzo9TajVb2bvkAVNnCS8Y4
	74FeEJdfTescfnnxVdgQ7n3X9ggkjX1927IRewZc2kT85gIwWX7okDyqRFjzuB7VnsvUrNGWcAN
	Dsh4D56Y8NWu2p1wMsHqXHJUmKCHVJnOBwdRXaI2Wiy2aAm41so4brsG5hEs73BBTCACKGKnzsl
	nzxnx+Inj1et8B14sf2l7lHum4HzKOe5GSL46Z+iLqSad
X-Received: by 2002:a05:6214:2b8b:b0:924:6ef2:3358 with SMTP id 6a1803df08f44-9249fe87ce7mr215311856d6.52.1798218095305;
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm157105446d6.9.2026.12.25.09.01.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] vhost: reject NEXT on indirect descriptors
Date: Fri, 25 Dec 2026 12:01:33 -0500
Message-ID: <20261225170133.6282-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
can chain up to vq->num indirect tables with a large len, and
get_indirect() translates each whole table.  Fail the chain if a
descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
suggested, since v1's entry count could be bypassed.

Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
32768-descriptor INDIRECT|NEXT chain completed before and failed after.

A reproducer is available on request.

v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com

 drivers/vhost/vhost.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..bf2f0e8e155f 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 			return -EFAULT;
 		}
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
+			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
+				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
+				return -EINVAL;
+			}
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
 					   log, log_num, &desc);
-- 
2.53.0

