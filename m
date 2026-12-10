Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886000;
	b=h5TKAQL2pnu4VCKSqsLuMQnhmeWk4rDCkxK9LMSTRP+bgcBoepvvf4hAKu82mbOwaQEi
	 m2pmfDj2TyR0YbClxDTPzbb5lp1W2PlvZ6v3OKcxeJA+SxzvEMQIOgUZLtywdYylFh0x/
	 wszl9c8E17XFNdUOV/XnchmIxwxvELVaOa+ebEROJUqA7r7u0PYG/FmcoOZ1p/97a5Knm
	 jL2YO6NLMW/MZDXv143cCssHPLbbUSIt6HiavP/8hp9FaEIsexC+XgQRCSk5FEaFvckDd
	 gww9rzNyhZxCOVHwm8ObVueQV9K0vQSGqRbU0XUz1Qhy9as2sqzndyMDFj0/5P2FkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oBPh6Vxuym71Nc887n5J452OhGhNt38mDH3uB/Du98Y=;
	b=MC4Kt2558RaoiXWtj7+4+iQKhfiIArAdiU46tZiAnNkccG5Zh/jiRKHyzPypvUSKbIML
	 chr/hLKAOIOq8m+uAqqZrZmJVC0xcWVApDXAz1gVoATvGI8KswFFU51vZGV5yhK6zttSR
	 pCafaex9TyB7KULF/myTnpWvcKI9I01bb0yaypKvlnylb2SOYwj57wsR8cMxyobuX/mRd
	 8XDPTI7EizVOED8Nt8IQvGNXqOIb/lbYdbxfE0QHLekNyCY+ed8EQL2zUSz3bBQVDHRJV
	 SllYAPXuM5mRnto7O9rdeqDi5hYjf6HnPpw4Hvhnd52vRU/+z1yTJ/v76jSWzbT76fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lv+mSmNX;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD6E606A31A;
	Thu, 10 Dec 2026 06:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Lv+mSmNX
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LuX1X3495491;
	Thu, 10 Dec 2026 06:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=oBPh6V
	xuym71Nc887n5J452OhGhNt38mDH3uB/Du98Y=; b=Lv+mSmNXHdxrK/Ld2u6Owe
	4ErdgOD406q0oi6U6449FMzIiDu26jNVHGW4qy0bfz2r1+lsnJMDu6N8MyeT1sse
	94HKazDy4Lcx9Toqe4Sm6aN6foAo7cXqTpCvw/HEW5EW4iXVPuB/xfjtKiQQ073x
	QWRCXiuOqtaB9GEiqAWmT6Ce3WRdN6iDOpEwNBI1ZF8nLakFNsRjXlFT8yQDW7i8
	S537S3FurE7Hi01Ph6vVjE/klcd/32CmjAJZPEXsneZj+PShOGXUXxmR7g6/1slc
	XOXNX3OJpiODMhZxWqDNki6x4RP03UYqhbA3xMeEVqCUC2NkK/Q1wOKVvorLzIFA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ukyvu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:59:47 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA28VgA3210503;
	Thu, 10 Dec 2026 06:59:47 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee288nn2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:59:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6xjoY11207540
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:59:45 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8433B58063;
	Thu, 10 Dec 2026 06:59:45 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7EC885805E;
	Thu, 10 Dec 2026 06:59:40 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:59:40 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com, atrajeev@linux.ibm.com,
        Gautam Menghani <gautam@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
Date: Thu, 10 Dec 2026 12:29:38 +0530
Message-ID: <179688591764.472712.11013257080335958245.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX6nhPYanaiaGD
 LdIv6C8Rg+E78/9VIHtiNGfEgRouogjItcQ+ah0dBO8Qxvi6qSfEpPFY9sk9TuMN2Oi4/ybMVj0
 gDe0wPkaColjYiaBiYzTJQSVbkJhs9CzR/By/qP6trnyLKInt3rBa1SBGSSNyFUhcib6Et77H/7
 NnA7J3q60SG/Tt6gUwo/bb3S/KFfFTSmebo9ZhfxzWnYLd4Fj/+x//z/gf5j3rpDoXVA4tDZmWU
 MHXggpsERJsietVO4GGCigGx4LCVLm4NFiBD2aYIXho6c+5TdWm6FLCb1FcBFpe4pJnyw/LX7vf
 UcBKS2Tms4aXBHY0Gth0hEp6xb8/Ezm1kdcc7f8ckAlsdAY7Hq739DvoSbVAdJXqC6RPkn543Ii
 q1J9MkXYyhkMGlSJSamPSslgyKWYgLER+j/b4CIthBfR1cR1AErElHsjHdRa10ug6niHEtf7HQr
 A/rHUsOi8xb5rjFCKHw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a4de3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=XHV2Uc4H2rUxuKkjlGMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: VgJthtxIP4c6s3MwvzXxmW5YKhtvcfCk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX4WCHxpENNRpS
 pMua0s6DdaK+dxTMAhUAKdP45eK8cClgiKzZg7gxINCZLclLhm/p9i2ToGbKZHgEszeoFPm6Ewh
 bWprwBD+NGmIfyh6BLePPnz/uk01MNg=
X-Proofpoint-ORIG-GUID: gGpHKN4nMySxKuGy6vmmJSrfeSQ7wtXW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100025

On Thu, 03 Dec 2026 19:09:20 +0530, Gautam Menghani wrote:
> The tracepoints for hcall entry/exit currently dump the numeric opcode,
> which is hard to decipher.
> 
>  # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>  # perf script | head -n 2
>  qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
>  qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/trace: Print hcall names instead of opcode
      https://git.kernel.org/powerpc/c/2833e46efc34c2bbcf3e3c88558ce5a2c473617c

cheers
