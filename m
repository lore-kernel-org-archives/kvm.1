Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639410;
	b=iiRDuSElpG5PfGrfqXU//0Q4J2b2gxY0ROCv3XzN7O66ZOuyygKRW5DKzc9RivNl4hxd
	 fggtKN8XglZ4NmDzsL/i/aK7ppbBMEcMLnP0HigkzPpcVR4sYwuRWAIyBSURFIx/OejaO
	 hzPupcn9T2mhWlipEfRyUL3OVo6bs45Sn7pka9o5k5r+rcH9yuAUovXhalgfnyRLv9m2K
	 h+/D320on2CwTRnKDSYxuj+gYYeo4enLARgHpYFL33DqqUUr7gQoKBCxqA1wnOC3JQKgx
	 IE8ujTZRHJ0LyOy2f9uQAMOc/UZ9tb2S1XNFfnbJdD5Z107ZgmMmuH/+6UPHstD6VGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9PxA8EjBwg3F/tm7nFZUzAV1I3fUy4mTT1XqI1yt1X4=;
	b=BN9/oI99ZmKjNnu7XU/J+hCCVcZoEPWsxE1Wj6X1IJNwpNxeh7f92rCg72W/pROmWcih
	 3FnjmjrXeLA3ktde8Hw9qWYjJ+7Zzm8CfRqab8kiaw2EHJrbYtEXHgWL6LoCdq8hkBpKh
	 KwEhPHphX0O7zrm3JqKQTKZ9lbvkQmPsXfbqFhap/4wzjlJ8/vg+JH2N9uXLSK22LieVb
	 VAa5zT8VARsnwrz1oJWmTRn9ZpHMLa6xyF14mt0FbVjmZp38m/+5G+Y6/HMJrpSM4yedv
	 TLqeU2HP+TQX9+FJ4FONOJ8ArTyubl2Vxyu6GgUgAoUcEyAe1quT+pRiY+Wrfl9sspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TZs5J67X;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66F7606A332;
	Mon,  7 Dec 2026 10:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66F7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TZs5J67X
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770Fp34036946;
	Mon, 7 Dec 2026 10:29:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=9PxA8E
	jBwg3F/tm7nFZUzAV1I3fUy4mTT1XqI1yt1X4=; b=TZs5J67XCVMWm9tyNMQR6s
	N+PCBMP9kFk6pV3P7FuOH7xniyvqkx+GBFy12rXJoSuKTcFzpFVOtB8CtU/B/FPx
	S34n6oB5SG7PmYyw1O1V0FjtbJuNsLCJvEF353ZlvnXlvfMoOtMRMlLHmf9fTxB+
	oXUnO7HD3PhJp/QU18MehY3gonEScfvPM/mv2R26bXPS+ytpiBEFE4UjdnHVCEQJ
	xWzc924cppHo5cidVBcWg50JXGJUsXIfIVrVEWCdsNEXmQRe6IMWB8Kb13LtfYsb
	JyHFbwSwvPqnbfzeW7OZV5DMtDQzANJr/3pKuUGCNu3Qam26D3DfBGrztwh3kCoA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qg8g1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:53 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nKqm2034537;
	Mon, 7 Dec 2026 10:29:52 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpmu4s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7ATpQm57803190
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:29:52 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A60B75804B;
	Mon,  7 Dec 2026 10:29:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8973E58055;
	Mon,  7 Dec 2026 10:29:46 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:29:46 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: linux-kernel@vger.kernel.org, Peng Fan <peng.fan@nxp.com>,
        linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org
Subject: Re: [PATCH] KVM: PPC: use assign_bit() where applicable
Date: Mon,  7 Dec 2026 15:59:44 +0530
Message-ID: <179663924643.701723.12282729347402885885.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260920022618.3145649-1-peng.fan@oss.nxp.com>
References: <20260920022618.3145649-1-peng.fan@oss.nxp.com>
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: jZdsmoPAJxZ_8k22T7ynNJ3AVhEcFOHe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX2DG9St5HNKeD
 yJZIUR88hybw20x4duuK7xdCXjsmu8GbdGjt32eeSTPtppVxLkCVuUwITCFPFIIp4UpN09UhR6C
 JYsBIYtLp2JgTDenkOxKY+JSha5qJFVZqYuxaZGp6RKWjzNDRST9fM4kfMBvAbK258T1WCQvHIC
 btJ8Q31jpaSNhhUmxNwVfX/Mviwu3nAtLouhya6D7l5r96h3GtUVYkBYfdxmYhX+wJJnNS5HdzD
 bgUfamKuVZwePuqaj1Nho6DKNEw8SkpLrl0mfrS2b9GwGk4IuuyH5Rwb3sGhpI/hHF4ebB6CbRh
 rI3sSrDpcKD645mLNRZnQff4VDYR2RDeVsRWentSpgKOO6EufDzK8/3WE3aiDcvVBwpe0Nem04e
 k5dTiaV0Fp5Ngdq2l6x5g+eYnw/xRuksLopLn5oXjS45kdXBpkg5CFl7SZQpgN7NL5NyYo519/K
 ZD8JavWeswrBPGBVYng==
X-Proofpoint-ORIG-GUID: iPXOjfYbgg3SpBmKR1sSyj4l-atmN0gj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX1yzhdvPn5vXP
 qZB+lxtJEtZfyrKl+OFnuF0kv+oNTPu4TnmYvYHx0SZlqhNt2PuhQf6mozTamwmq86gpMWES2Od
 1Ba8rmmB77I/yJ26rxlMEFx5kEX34kc=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b168aa1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=m00T_AI9X8hIek5_5zEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

On Sun, 20 Sep 2026 10:26:17 +0800, Peng Fan (OSS) wrote:
> Convert open-coded if/else with set_bit/clear_bit to the assign_bit API.
> 
> 

Applied to powerpc/next.

[1/1] KVM: PPC: use assign_bit() where applicable
      https://git.kernel.org/powerpc/c/4de38631437e16bc20879135fe09902fec1e9d59

cheers
