Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832816;
	b=v+ce/z6YP6TpGGYKrsyh+8GlHR8W2esGFRheDdg/3pOctyu+QaaIhL8PjDncT5ZDRJ3P
	 CoasUvVtfWyM05Q+eeR9c0N9Q0ObrJzxZgi2RADtN/W9kd946hL5Q1SxLPh7foUgbE+SY
	 Vidcvu4plEnnyJog9Y9amhIc5jjK51EeD/bCbJ300/PjszA/zpWsVGoBrkAuon2+1h6Bf
	 DUqPp5EmX3OHX0lyC9KBbS8i8kqYj+DNCn9Xi1ZicUyjGKen7Rgr/GXOkqoXPZBV3t2SN
	 ey+TfY4d0nx1Lf/bqK9tHxFBOmFmk3e+4fUaZ9N5XHLvylC9FbZ3RzwWkvNdwKtWgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
	b=qme3bbZzHPKmoGOHeYUc8D+mPkl6GlG8vF0Ba0PrCnIDluFOgD/fXUkSgq1Lit9zqOpG
	 rDrjQSfGS3Gu/LPT7C1+qvp17mWm/aler6UtTNy3n5Q7sc4nV9YNGgT1JtyyKwzr8symc
	 +zxTfWmzyNIG+obvJC3kGhJ5uzjCdNMcMZRrcTMRRjF2Z+jwhqcC1hCe/qSbqOfkxuN2I
	 lsD5VJUeFSnsfeNivDoJtLUbUDumrhPMP6ocLN6qhjR7pwLj0mlprQjr5RFIs4QORospD
	 /9ogc19JzrbydK8A9cHyJir+DdMuRN1hEx6/07Q2husi+eCtPBAZnsERw4Wcty+EO+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd4yw+bt;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD68606A685
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 19:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD68606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd4yw+bt
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c3cd0337c5so55253851fa.2
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 11:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832814; x=1799437614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=zd4yw+btshAJnEMglMDUfnq0BnY8OMUlKfK2fB79lB5Xf7X7hh722+06NpnN/3ngdJ
         ZILllXDkG7Go+F/RZplTGny0/UuEEoLgY0EvR3L80OR8s6XxgBj+9iwjfeRSCUrNhbh3
         UNhBG0pq0YsTmRYuDBrfdLoQx1f6yijAQ6vT8thjOmmm3braE/fUehE+LtMrs8wQiJoa
         AvnAQSJp3vjofZ3i/53jB/Wr7sw5ydKax0Unm2Ph07/d1WG90UCU3d6W5RLKwzbjyuF3
         yMfp+HRrPbTTceKjZtGD0gTv1jIyBTiSoRLeF7Ei4rZqo4asCjU9cwtS0869DsufEUYE
         OPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832814; x=1799437614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=kHX570mk0aRvmz8c/a3XB5/vcLag2vuk6M3GCQgXg2Q/kKknGXIgTtSdQ/1UJnzm2Y
         uZVGxgYr0nU/5wjT7wQeRHXsHZK8YAeO9Jwg+sc9x9uN5nbNDOHa6+ofZKQG1ib3IU8Y
         C4dCAuoBTcf1MI/3D6RM1+0d97/KWxC8sO67rg8bGivVyAOIjYFnn3gMLZbH1sfnulP1
         T90+33R+rJ1Fyk1HOFwtVmuu9zxYckOVOmJRW3gSNJn6b8wvHVQpjG+VfHGqlJBjSPzN
         s4IdnF8NRjoSQIxBmoc2MOBE12WG0ndSqW3HgutnUQPpyPGLV3IMkvVxQw29CyR1Tu/M
         NlVw==
X-Forwarded-Encrypted: i=1; AL+hErG5V3VacY3NtqkcEAtJ2OaAOBoTZPt1eU4pN7/+YHh8r1qFb94wnZlx/kIsNmtaIzM84h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYx+mgSq3s5HowYBoe4Msi0Jj+AQ7MLpgBMvKQ/OwhSLiUMb+u
	7bNqiobOPA1XD5D9P/OoniA+nfbletOhdLgrw62+QG2hCF4x8tvhq54d
X-Gm-Gg: AZFdTZeBUFxeXEJVcR0XomoCQ/uD1dSoO/m/F54obo7SFnNF0DL8nd2sXweaQoTTJ3i
	JD3lwF4q78biS1Do8ACsbAeNgipvG5t1XtNnFs3bWLTgF7z/eN6k09cE22Y2sx/k7/2J6RspB6D
	nD3wDh6ND6pGtIzTpNTDbIbF5/IE4kFlIKF3kicPaSn/dkeEIoylTXIl5k6Cr1sJ3ELGOUp2VBi
	zie1nnpkDRkO8znxSaTaLEmapYz/7xVlU48l1vcNyv4FPAyxVY8SGD+RWs2avCTt3j5HB9casHB
	x3ikZcdoZ5CaW3IOYTUAAzfnE+VQFrURcI6HrZyNlUQNsZuVqjRjGYOICak0euPmkLxEE6fr+qZ
	9vL089t6TiG83qqxbqSOAmwEMfMPgEelbC4ZzHXfO5xqYYsK9l7gAEDSxJQ52oirG4o/CmnwDgj
	ldCrKLkF6qsWOBp/XEODGB4f4rm4z//tUy+ZFblFHedz359wgzDsyVIgGumvrLeLGAmYfUTNUku
	2gDBU2JkshiaO3fsE0PI7bHiD/a/ht27sxPuaGXXtWN5cbYq6QreNdbXv5JUKdtFel3KTWvjdAQ
	QB9g96aGCd6HELDg1lz9cfz3alZ9ylH/ynZbTwKETA0ogSYBm8cDfS4JnZfvHiRDN8VyFikNnPM
	cX1/5+GBSSAhgCpaHSxaBhzHEsZlC5Iixs9ofQMJqNb06XgL169JGnjKCVIATxTOprzg=
X-Received: by 2002:a05:6512:61ac:b0:5c3:1d67:4091 with SMTP id 2adb3069b0e04-5c5a3d075f0mr7309607e87.29.1798832813670;
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 2/8] net: add NETDEV_XSK_POOL_DISABLE notification
Date: Fri,  1 Jan 2027 21:45:32 +0200
Message-ID: <20270101194538.934666-3-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Consumers of driver's (tun in this case) XSK descriptors (vhost for
example) can retain references to them outside of the driver's own
queues. These references need to be removed before the pool itself
can be removed.

Add a NETDEV_XSK_POOL_DISABLE notification that will notify consumers
that pool is being torn down.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 include/linux/netdevice.h | 1 +
 net/core/dev.c            | 2 +-
 net/core/lock_debug.c     | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index eb88ffa82033..7db4be61e3d3 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3303,6 +3303,7 @@ enum netdev_cmd {
 	NETDEV_OFFLOAD_XSTATS_REPORT_USED,
 	NETDEV_OFFLOAD_XSTATS_REPORT_DELTA,
 	NETDEV_XDP_FEAT_CHANGE,
+	NETDEV_XSK_POOL_DISABLE,
 };
 const char *netdev_cmd_to_name(enum netdev_cmd cmd);
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 9d08c3a33600..cde80cda62d2 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1938,7 +1938,7 @@ const char *netdev_cmd_to_name(enum netdev_cmd cmd)
 	N(SVLAN_FILTER_PUSH_INFO) N(SVLAN_FILTER_DROP_INFO)
 	N(PRE_CHANGEADDR) N(OFFLOAD_XSTATS_ENABLE) N(OFFLOAD_XSTATS_DISABLE)
 	N(OFFLOAD_XSTATS_REPORT_USED) N(OFFLOAD_XSTATS_REPORT_DELTA)
-	N(XDP_FEAT_CHANGE)
+	N(XDP_FEAT_CHANGE) N(XSK_POOL_DISABLE)
 	}
 #undef N
 	return "UNKNOWN_NETDEV_EVENT";
diff --git a/net/core/lock_debug.c b/net/core/lock_debug.c
index abc4c00728b1..eff647e23904 100644
--- a/net/core/lock_debug.c
+++ b/net/core/lock_debug.c
@@ -61,6 +61,7 @@ int netdev_debug_event(struct notifier_block *nb, unsigned long event,
 	case NETDEV_OFFLOAD_XSTATS_DISABLE:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_USED:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_DELTA:
+	case NETDEV_XSK_POOL_DISABLE:
 		ASSERT_RTNL();
 		break;
 
-- 
2.43.0

